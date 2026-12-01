// JarvisHelper: mały agent (bez okna i ikony w Docku) z własną zgodą systemową
// na Kalendarz i Przypomnienia. Zastępuje `ical` uruchamiane przez Terminal.app.
//
// Użycie: open -g -j -W -n -a JarvisHelper.app --args <operacja> <plik_wyjścia> [argumenty...]
// Wynik zawsze trafia do <plik_wyjścia> jako JSON: {"ok":true,"data":...} albo
// {"ok":false,"error":"..."} (zapis atomowy, żeby wołający nie czytał połówki).
//
// Operacje:
//   auth                          poproś o zgodę na Kalendarz i Przypomnienia
//   today                         wydarzenia na dziś: {events:[...], plain:"..."}
//   add <tytuł> <YYYY-MM-DD HH:MM> [<koniec>]   dodaj wydarzenie (domyślnie +1 h)
//   search <fragment tytułu>      wydarzenia ±365 dni
//   delete <id> <start_date>      usuń jedno wystąpienie (nigdy całej serii)
//   reminders                     niezakończone przypomnienia na dziś i zaległe
import AppKit
import EventKit
import Foundation

let store = EKEventStore()
let isoOut: ISO8601DateFormatter = {
    let f = ISO8601DateFormatter()
    f.formatOptions = [.withInternetDateTime]
    return f
}()
let isoMs: ISO8601DateFormatter = {
    let f = ISO8601DateFormatter()
    f.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
    return f
}()

struct Fail: Error { let message: String }

var outPath = ""

func writeResult(_ obj: [String: Any]) {
    guard !outPath.isEmpty,
          let data = try? JSONSerialization.data(withJSONObject: obj, options: [.sortedKeys]) else { return }
    let tmp = outPath + ".tmp"
    do {
        try data.write(to: URL(fileURLWithPath: tmp))
        _ = try? FileManager.default.removeItem(atPath: outPath)
        try FileManager.default.moveItem(atPath: tmp, toPath: outPath)
    } catch {
        FileHandle.standardError.write(Data("zapis wyniku nieudany: \(error)\n".utf8))
    }
}

func finish(_ obj: [String: Any]) -> Never {
    writeResult(obj)
    exit((obj["ok"] as? Bool) == true ? 0 : 1)
}

func requestAccess(events: Bool, reminders: Bool) throws {
    if events {
        let sem = DispatchSemaphore(value: 0)
        var granted = false
        var err: Error?
        store.requestFullAccessToEvents { g, e in granted = g; err = e; sem.signal() }
        sem.wait()
        if !granted {
            throw Fail(message: "brak zgody na Kalendarz (Ustawienia systemu > Prywatność i ochrona > Kalendarze > JarvisHelper)" + (err.map { ": \($0.localizedDescription)" } ?? ""))
        }
    }
    if reminders {
        let sem = DispatchSemaphore(value: 0)
        var granted = false
        var err: Error?
        store.requestFullAccessToReminders { g, e in granted = g; err = e; sem.signal() }
        sem.wait()
        if !granted {
            throw Fail(message: "brak zgody na Przypomnienia (Ustawienia systemu > Prywatność i ochrona > Przypomnienia > JarvisHelper)" + (err.map { ": \($0.localizedDescription)" } ?? ""))
        }
    }
}

func selfStatus(_ ev: EKEvent) -> String {
    guard let me = ev.attendees?.first(where: { $0.isCurrentUser }) else { return "none" }
    switch me.participantStatus {
    case .accepted: return "accepted"
    case .declined: return "declined"
    case .tentative: return "tentative"
    case .pending: return "pending"
    default: return "none"
    }
}

func eventStatus(_ ev: EKEvent) -> String {
    switch ev.status {
    case .canceled: return "canceled"
    case .confirmed: return "confirmed"
    case .tentative: return "tentative"
    default: return "none"
    }
}

// Pola zgodne z wynikiem `ical ... -o json`, żeby brief_message.py i bot
// działały bez zmian.
func eventJSON(_ ev: EKEvent) -> [String: Any] {
    var d: [String: Any] = [
        "id": ev.eventIdentifier ?? "",
        "title": ev.title ?? "",
        "start_date": isoOut.string(from: ev.startDate),
        "end_date": isoOut.string(from: ev.endDate),
        "all_day": ev.isAllDay,
        "calendar": ev.calendar?.title ?? "",
        "location": ev.location ?? "",
        "self_status": selfStatus(ev),
        "status": eventStatus(ev),
        "recurring": ev.hasRecurrenceRules,
        "timezone": (ev.timeZone ?? TimeZone.current).identifier,
    ]
    if let c = ev.creationDate { d["created_at"] = isoMs.string(from: c) }
    if let m = ev.lastModifiedDate { d["modified_at"] = isoMs.string(from: m) }
    return d
}

func hm(_ d: Date) -> String {
    let f = DateFormatter()
    f.dateFormat = "HH:mm"
    return f.string(from: d)
}

func plainLine(_ i: Int, _ ev: EKEvent) -> String {
    let when = ev.isAllDay ? "cały dzień" : "\(hm(ev.startDate))-\(hm(ev.endDate))"
    var s = "#\(i) [\(when)] \(ev.title ?? "") (\(ev.calendar?.title ?? ""))"
    if let loc = ev.location, !loc.isEmpty { s += " @ \(loc)" }
    return s
}

func events(from: Date, to: Date) -> [EKEvent] {
    let pred = store.predicateForEvents(withStart: from, end: to, calendars: nil)
    return store.events(matching: pred).sorted { $0.startDate < $1.startDate }
}

func parseLocal(_ s: String) throws -> Date {
    let f = DateFormatter()
    f.locale = Locale(identifier: "en_US_POSIX")
    f.timeZone = TimeZone.current
    for fmt in ["yyyy-MM-dd HH:mm", "yyyy-MM-dd'T'HH:mm", "yyyy-MM-dd"] {
        f.dateFormat = fmt
        if let d = f.date(from: s) { return d }
    }
    throw Fail(message: "nie rozumiem daty: \(s)")
}

func run(_ op: String, _ args: [String]) throws -> Any {
    switch op {
    case "auth":
        try requestAccess(events: true, reminders: true)
        return ["events": true, "reminders": true]

    case "today":
        try requestAccess(events: true, reminders: false)
        let cal = Calendar.current
        let start = cal.startOfDay(for: Date())
        let end = cal.date(byAdding: .day, value: 1, to: start)!.addingTimeInterval(-1)
        let list = events(from: start, to: end)
        let plain = list.enumerated().map { plainLine($0.offset + 1, $0.element) }.joined(separator: "\n")
        return ["events": list.map(eventJSON), "plain": plain]

    case "add":
        try requestAccess(events: true, reminders: false)
        guard args.count >= 2 else { throw Fail(message: "add: podaj tytuł i datę startu") }
        let start = try parseLocal(args[1])
        let end = args.count >= 3 ? try parseLocal(args[2]) : start.addingTimeInterval(3600)
        guard let calendar = store.defaultCalendarForNewEvents else {
            throw Fail(message: "brak domyślnego kalendarza dla nowych wydarzeń")
        }
        let ev = EKEvent(eventStore: store)
        ev.title = args[0]
        ev.startDate = start
        ev.endDate = end
        ev.calendar = calendar
        try store.save(ev, span: .thisEvent, commit: true)
        return eventJSON(ev)

    case "search":
        try requestAccess(events: true, reminders: false)
        guard let q = args.first, !q.isEmpty else { throw Fail(message: "search: podaj fragment tytułu") }
        let now = Date()
        let list = events(from: now.addingTimeInterval(-365 * 86400), to: now.addingTimeInterval(365 * 86400))
            .filter { ($0.title ?? "").range(of: q, options: [.caseInsensitive, .diacriticInsensitive]) != nil }
        return list.map(eventJSON)

    case "delete":
        try requestAccess(events: true, reminders: false)
        guard args.count >= 2, let at = isoOut.date(from: args[1]) else {
            throw Fail(message: "delete: podaj id i start_date (ISO)")
        }
        let match = events(from: at.addingTimeInterval(-60), to: at.addingTimeInterval(60))
            .first { $0.eventIdentifier == args[0] && abs($0.startDate.timeIntervalSince(at)) < 1 }
        guard let ev = match else { throw Fail(message: "nie znaleziono wydarzenia do usunięcia") }
        try store.remove(ev, span: .thisEvent, commit: true)
        return ["deleted": args[0]]

    case "reminders":
        try requestAccess(events: false, reminders: true)
        let end = Calendar.current.date(byAdding: .day, value: 1, to: Calendar.current.startOfDay(for: Date()))!
        let pred = store.predicateForIncompleteReminders(withDueDateStarting: nil, ending: end, calendars: nil)
        let sem = DispatchSemaphore(value: 0)
        var out: [[String: Any]] = []
        store.fetchReminders(matching: pred) { items in
            out = (items ?? []).map { r in
                var d: [String: Any] = ["id": r.calendarItemIdentifier, "title": r.title ?? "", "list": r.calendar?.title ?? ""]
                if let due = r.dueDateComponents?.date { d["due_date"] = isoOut.string(from: due) }
                return d
            }
            sem.signal()
        }
        sem.wait()
        return out

    default:
        throw Fail(message: "nieznana operacja: \(op)")
    }
}

let argv = Array(CommandLine.arguments.dropFirst())
guard argv.count >= 2 else {
    FileHandle.standardError.write(Data("użycie: JarvisHelper <operacja> <plik_wyjścia> [argumenty...]\n".utf8))
    exit(2)
}
let op = argv[0]
outPath = argv[1]
let extra = Array(argv.dropFirst(2))

let app = NSApplication.shared
app.setActivationPolicy(.accessory)

// Okno na zgodę systemową przy pierwszym uruchomieniu bywa wolne (czeka na
// kliknięcie), potem wystarcza kilka sekund.
let deadline: Double = op == "auth" ? 300 : 45
DispatchQueue.global().asyncAfter(deadline: .now() + deadline) {
    finish(["ok": false, "error": "przekroczono limit \(Int(deadline)) s (czy zgoda na Kalendarz została nadana?)"])
}
DispatchQueue.global().async {
    do {
        let data = try run(op, extra)
        finish(["ok": true, "data": data])
    } catch let e as Fail {
        finish(["ok": false, "error": e.message])
    } catch {
        finish(["ok": false, "error": error.localizedDescription])
    }
}
app.run()
