# launchd agents

Kopie referencyjne plistów launchd. Działające kopie leżą w
`~/Library/LaunchAgents/` - po zmianie pliku tutaj skopiuj go tam i przeładuj.

| Label | Co robi | Kiedy |
|---|---|---|
| `com.antonbrain.garminsync` | `scripts/refresh_all.sh`: Garmin → Hevy → waga → dashboard | 11:20, 15:30, 21:00, przy logowaniu (`RunAtLoad`), po wybudzeniu jeśli termin wypadł we śnie |
| `com.antonbrain.morningbrief` | `scripts/morning-brief.sh`: notatka dnia + brief na Telegram; kalendarz czyta `scripts/ical-today.sh` przez JarvisHelper.app | 7:00, przy logowaniu, po wybudzeniu (wysyła najwyżej raz dziennie, tylko przed 14:00) |
| `com.antonbrain.telegrambot` | `/bin/bash scripts/start-bot.command` (bez Terminala; kalendarz przez JarvisHelper.app); pętla restartuje `node bot.js` po kodzie ≠ 0 | przy logowaniu |
| `com.antonbrain.botwatchdog` | `scripts/bot_watchdog.sh`: wskrzesza bota, gdy nie działa ani bot, ani pętla restartu | co 3 min i przy logowaniu |

## Instalacja / przeładowanie po zmianie

```bash
cp scripts/launchd/com.antonbrain.*.plist ~/Library/LaunchAgents/
for l in garminsync morningbrief telegrambot botwatchdog; do
  launchctl bootout gui/$(id -u)/com.antonbrain.$l 2>/dev/null
  launchctl bootstrap gui/$(id -u) ~/Library/LaunchAgents/com.antonbrain.$l.plist
done
```

## Diagnostyka

- `/status` w bocie: ostatni sukces, wynik kroków, stan zadań launchd, uptime bota.
- `data/status.json`: wynik każdego kroku (`garmin`, `hevy`, `waga`, `dashboard`, `morning_brief`) z komendą naprawczą.
- Logi (każda linia z datą, rotacja przy 1 MB): `logs/refresh.log`, `logs/morning-brief.log`, `logs/bot.log`, `logs/watchdog.log`; `logs/launchd-jobs.log` łapie tylko to, co wymknęło się skryptom.
- `launchctl print gui/$(id -u)/com.antonbrain.garminsync | grep -E "runs|last exit"`.
- Przy awarii kroku idzie alert na Telegram (raz dziennie na krok) z komendą naprawczą.
  Tokeny Garmin nieważne → `cd ~/anton_brain && .venv/bin/python scripts/garmin_login.py && scripts/refresh_all.sh`.

## Bot bez okna Terminala: JarvisHelper

Bot działa wyłącznie pod launchd (`com.antonbrain.telegrambot` uruchamia `scripts/start-bot.command` przez `/bin/bash`), bez okna i ikony Terminala. Dostęp do Kalendarza ma osobna mała aplikacja `scripts/helper/JarvisHelper.app` (Swift + EventKit, `LSUIElement`, więc bez ikony w Docku), która ma **własną** zgodę systemową, niezależną od Terminala.

- Źródło: `scripts/helper/src/main.swift`; budowanie: `scripts/helper/build.sh` (`.app` jest w `.gitignore`).
- Wywołanie: `open -g -j -W -n -a scripts/helper/JarvisHelper.app --args <operacja> <plik_wyjścia> [argumenty]`. Helper zapisuje JSON do pliku (u bota w `data/tmp/`), a wołający czeka na zakończenie z limitem czasu. Wygodny wrapper: `scripts/helper/call.sh`; w Node: `scripts/helper/helper.js`.
- Operacje: `auth` (prosi o zgodę na Kalendarz i Przypomnienia), `today`, `add`, `search`, `delete`, `reminders`. Bot używa `add`/`search`/`delete` (`/event`, `/usun`), a `morning-brief.sh` operacji `today` przez `scripts/ical-today.sh` (ponawianie 5× co 30 s i rezerwa „kalendarz chwilowo niedostępny” zostają).
- **Zgoda:** po pierwszym uruchomieniu (albo po każdej przebudowie, bo podpis jest ad hoc) uruchom `scripts/helper/call.sh auth /tmp/jarvis-auth.json` i kliknij „Zezwól” przy Kalendarzu i Przypomnieniach. Ręcznie: Ustawienia systemu > Prywatność i ochrona > Kalendarze (oraz Przypomnienia) > JarvisHelper.
- **Restart bota:** `launchctl bootout gui/$(id -u)/com.antonbrain.telegrambot; launchctl bootstrap gui/$(id -u) ~/Library/LaunchAgents/com.antonbrain.telegrambot.plist` albo `kill $(cat data/bot.pid)` (pętla w `start-bot.command` wstaje po 10 s).
