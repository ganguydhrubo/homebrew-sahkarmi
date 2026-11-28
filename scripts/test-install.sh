#!/usr/bin/env bash
# Installs Sahkarmi from this tap the way a Mac owner does, opens it, closes it and removes it.
set -euo pipefail

out="test-output"
app="/Applications/Sahkarmi.app"
mkdir -p "$out"
note() { printf '\n== %s\n' "$*"; }
running() { pgrep -x Sahkarmi >/dev/null 2>&1; }

note "This Mac"
sw_vers
uname -m
brew --version

note "1. Use this copy of the tap"
git config user.name "tap test"
git config user.email "tap-test@example.invalid"
git add -A
git commit -q -m "cask under test" --allow-empty
brew untap ganguydhrubo/sahkarmi 2>/dev/null || true
brew tap ganguydhrubo/sahkarmi "$PWD"

note "2. brew install --cask ganguydhrubo/sahkarmi/sahkarmi"
brew install --cask ganguydhrubo/sahkarmi/sahkarmi
test -d "$app"
/usr/libexec/PlistBuddy -c "Print :CFBundleShortVersionString" "$app/Contents/Info.plist"
lipo -archs "$app/Contents/MacOS/Sahkarmi"
codesign --verify --deep --strict --verbose=2 "$app"
if xattr -p com.apple.quarantine "$app" >/dev/null 2>&1; then
  echo "The download mark is still on the app: macOS would hold back the first open." >&2
  exit 1
fi
echo "no download mark on the app"

note "3. Open it like an owner (Finder / Dock)"
open "$app"
for _ in $(seq 1 60); do running && break; sleep 1; done
if ! running; then
  screencapture -x "$out/did-not-start.png" 2>/dev/null || true
  echo "Sahkarmi did not start." >&2
  exit 1
fi
sleep 25
screencapture -x "$out/open.png" 2>/dev/null || true
if ! running; then
  echo "Sahkarmi closed by itself." >&2
  exit 1
fi
"$app/Contents/Resources/bin/opencode" --version

note "4. Close and remove"
pkill -TERM -x Sahkarmi || true
for _ in $(seq 1 20); do running || break; sleep 1; done
pkill -KILL -x Sahkarmi 2>/dev/null || true
brew uninstall --cask sahkarmi
if [[ -d "$app" ]]; then
  echo "brew uninstall left the app behind." >&2
  exit 1
fi
crashes="$(find "$HOME/Library/Logs/DiagnosticReports" -iname '*Sahkarmi*' 2>/dev/null || true)"
if [[ -n "$crashes" ]]; then
  echo "Crash reports found: $crashes" >&2
  exit 1
fi
note "Done: installed with Homebrew, opened, closed and removed on $(sw_vers -productVersion) ($(uname -m))"
