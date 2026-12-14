#!/usr/bin/env bash
# Undo init-mempalace.sh. Safe to run many times. Usage: ./remove-mempalace-config.sh [--purge]
# --purge also deletes the palace data in ~/.mempalace. Default keeps it.
set -u
BIN="$HOME/.local/bin"
FAIL=()

say()  { echo "▶ $*"; }
ok()   { echo "  ✓ $*"; }
run()  { "$@" || { echo "  ✗ Failed: $*"; FAIL+=("$*"); }; }
# Replace a file only if the content changed. Keep one backup.
put()  { # $1 = new content file, $2 = target
  cmp -s "$1" "$2" && { ok "$2 unchanged"; return; }
  cp "$2" "$2.bak.$(date +%s)"; cp "$1" "$2" && ok "cleaned $2"
}
strip() { awk '/(mempalace-shared-brain|mempalace-search-first):start/{s=1} !s{print} /(mempalace-shared-brain|mempalace-search-first):end/{s=0}' "$1" | awk 'NF{for(;b>0;b--)print ""; print; next}{b++}'; }

command -v jq >/dev/null || { echo "  ✗ jq missing. Install jq."; exit 1; }
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT

say "git ignore"
if [ -f ~/.config/git/ignore ]; then
  grep -vxF -e mempalace.yaml -e entities.json ~/.config/git/ignore > "$TMP/ignore"
  put "$TMP/ignore" ~/.config/git/ignore
else ok "nothing to clean"; fi

say "helper scripts"
for s in mempalace-autoinit mempalace-remind; do
  [ -L "$BIN/$s" ] && { rm "$BIN/$s"; ok "removed $s"; } || ok "$s not linked"
done

say "rules"
if [ -f ~/.claude/CLAUDE.md ]; then strip ~/.claude/CLAUDE.md > "$TMP/claude.md"; put "$TMP/claude.md" ~/.claude/CLAUDE.md; else ok "no CLAUDE.md"; fi

say "MCP server"
command -v claude >/dev/null && { claude mcp list 2>/dev/null | grep -q '^mempalace' && run claude mcp remove mempalace -s user || ok "claude mcp not added"; }

say "hooks"
# Keep every hook that does not use a mempalace- command. Claude entries use .hooks[].
DEL='if .hooks then .hooks |= with_entries(.value |= map(select(((.hooks // [.]) | map(.command // "") | any(contains("mempalace-"))) | not))) else . end'
for f in ~/.claude/settings.json; do
  [ -f "$f" ] && { jq "$DEL" "$f" > "$TMP/h.json" && put "$TMP/h.json" "$f" || { echo "  ✗ Failed: $f"; FAIL+=("$f"); }; } || ok "no $f"
done

if [ "${1:-}" = "--purge" ]; then
  say "purge palace data"
  rm -rf ~/.mempalace && ok "deleted ~/.mempalace"
fi

echo
if [ ${#FAIL[@]} -eq 0 ]; then
  echo "OK: MemPalace config is removed. Restart Claude Code."
else
  echo "NOT OK: ${#FAIL[@]} problem(s)."
  printf ' - %s\n' "${FAIL[@]}"
fi
