#!/usr/bin/env bash
# Builds dist/DailyCoach-Setup-Windows.zip (Electron runtime included) and dist/DailyCoach-Lite-Windows.zip,
# plus dist/notes.md for the GitHub release. Used by .github/workflows/release.yml; runs locally too.
# ELECTRON_ZIP=/path/to/electron-vX-win32-x64.zip skips the download.
set -euo pipefail
ROOT=$(cd "$(dirname "$0")/.." && pwd)
EV=$(node -p "require('$ROOT/installer/electron.json').version")
VERSION=$(node -p "require('$ROOT/app/package.json').version")
OUT="$ROOT/dist"
rm -rf "$OUT" && mkdir -p "$OUT"

ZIP="${ELECTRON_ZIP:-$OUT/electron.zip}"
if [ ! -f "$ZIP" ]; then
  curl -fsSL -o "$ZIP" "https://github.com/electron/electron/releases/download/v$EV/electron-v$EV-win32-x64.zip"
fi

common() { # $1 = package folder
  mkdir -p "$1/claude-skill"
  cp "$ROOT/installer/uninstall.ps1" "$ROOT/installer/Install.cmd" "$ROOT/installer/Uninstall.cmd" "$ROOT/installer/icon.ico" "$1/"
  cp "$ROOT/app/SKILL.md" "$1/claude-skill/"
  cp -r "$ROOT/examples" "$1/"
  cp "$ROOT/GUIDELINE.md" "$1/"
  sed 's/$/\r/' "$ROOT/installer/README.txt" > "$1/README.txt"
}

# Full: Electron runtime renamed to DailyCoach.exe, app in resources/app
F="$OUT/full/DailyCoach"; mkdir -p "$F/app"
(cd "$F/app" && unzip -q "$ZIP" && mv electron.exe DailyCoach.exe && rm -f resources/default_app.asar && mkdir -p resources/app)
cp "$ROOT"/app/* "$F/app/resources/app/"
common "$F"; cp "$ROOT/installer/install-full.ps1" "$F/install.ps1"

# Lite: app files only; the installer fetches Electron with npm
L="$OUT/lite/DailyCoach"; mkdir -p "$L/app"
cp "$ROOT"/app/* "$L/app/"
common "$L"; sed "s/electron@[0-9.]*/electron@$EV/" "$ROOT/installer/install.ps1" > "$L/install.ps1"

(cd "$OUT/full" && zip -qr -9 ../DailyCoach-Setup-Windows.zip DailyCoach)
(cd "$OUT/lite" && zip -qr -9 ../DailyCoach-Lite-Windows.zip DailyCoach)
rm -rf "$OUT/full" "$OUT/lite" "$OUT/electron.zip"

NOTES=$(node -p "require('$ROOT/app/manifest.json').notes || ''")
node -e "const fs=require('fs');fs.writeFileSync('$OUT/notes.md',fs.readFileSync('$ROOT/installer/release-notes.md','utf8').replace('{{VERSION}}',process.argv[1]).replace('{{NOTES}}',process.argv[2]))" "$VERSION" "$NOTES"
ls -la "$OUT"
