#!/usr/bin/env bash
# Remove Ollama (app, service, models) and Cursor (app, settings, caches). Safe to run many times.
# Usage: ./cleanup.sh
set -u
FAIL=()

say() { echo "▶ $*"; }
ok()  { echo "  ✓ $*"; }
run() { "$@" || { echo "  ✗ Failed: $*"; FAIL+=("$*"); }; }
rmp() { for P in "$@"; do [ -e "$P" ] && { run rm -rf "$P"; ok "removed $P"; }; done; }

say "ollama"
brew services list 2>/dev/null | grep -q '^ollama ' && run brew services stop ollama
pkill -x ollama 2>/dev/null; pkill -x Ollama 2>/dev/null
brew list --formula ollama >/dev/null 2>&1 && run brew uninstall --formula ollama
brew list --cask ollama-app >/dev/null 2>&1 && run brew uninstall --zap --cask ollama-app
rmp /Applications/Ollama.app ~/.ollama ~/Library/Application\ Support/Ollama ~/Library/Caches/com.electron.ollama \
  ~/Library/Saved\ Application\ State/com.electron.ollama.savedState
ok "done"

say "cursor"
osascript -e 'quit app "Cursor"' 2>/dev/null
brew list --cask cursor >/dev/null 2>&1 && run brew uninstall --zap --cask cursor
rmp /Applications/Cursor.app ~/.cursor ~/.cursor-tutor ~/Library/Application\ Support/Cursor ~/Library/Caches/Cursor \
  ~/Library/Caches/com.todesktop.230313mzl4w4u92 ~/Library/Caches/com.todesktop.230313mzl4w4u92.ShipIt \
  ~/Library/Preferences/com.todesktop.230313mzl4w4u92.plist ~/Library/Saved\ Application\ State/com.todesktop.230313mzl4w4u92.savedState \
  ~/Library/Logs/Cursor
ok "done"

echo
if [ ${#FAIL[@]} -eq 0 ]; then echo "OK: Ollama and Cursor are removed."
else echo "NOT OK: ${#FAIL[@]} problem(s)."; printf ' - %s\n' "${FAIL[@]}"; fi
