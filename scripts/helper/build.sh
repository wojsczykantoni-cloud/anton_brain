#!/bin/bash
# Buduje scripts/helper/JarvisHelper.app (swiftc + EventKit) i podpisuje ad hoc.
# Po każdej przebudowie macOS traktuje helpera jak nową aplikację: zgodę na
# Kalendarz/Przypomnienia trzeba nadać od nowa (scripts/helper/grant.sh).
set -euo pipefail
cd "$(dirname "$0")"
APP="JarvisHelper.app"
rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS"
cat > "$APP/Contents/Info.plist" <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleIdentifier</key><string>com.antonbrain.jarvishelper</string>
    <key>CFBundleName</key><string>JarvisHelper</string>
    <key>CFBundleDisplayName</key><string>JarvisHelper</string>
    <key>CFBundleExecutable</key><string>JarvisHelper</string>
    <key>CFBundlePackageType</key><string>APPL</string>
    <key>CFBundleVersion</key><string>1</string>
    <key>CFBundleShortVersionString</key><string>1.0</string>
    <key>LSMinimumSystemVersion</key><string>14.0</string>
    <key>LSUIElement</key><true/>
    <key>NSCalendarsFullAccessUsageDescription</key>
    <string>Jarvis czyta i dodaje wydarzenia w Kalendarzu (/event, /usun, poranny brief).</string>
    <key>NSCalendarsUsageDescription</key>
    <string>Jarvis czyta i dodaje wydarzenia w Kalendarzu (/event, /usun, poranny brief).</string>
    <key>NSRemindersFullAccessUsageDescription</key>
    <string>Jarvis może czytać Twoje przypomnienia do porannego briefu.</string>
    <key>NSRemindersUsageDescription</key>
    <string>Jarvis może czytać Twoje przypomnienia do porannego briefu.</string>
</dict>
</plist>
PLIST
swiftc -O -o "$APP/Contents/MacOS/JarvisHelper" src/main.swift -framework EventKit -framework AppKit
codesign --force --sign - --identifier com.antonbrain.jarvishelper "$APP"
echo "Zbudowano $(pwd)/$APP"
