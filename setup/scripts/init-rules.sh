#!/usr/bin/env bash
# Install the coding style rule for Claude Code. Safe to run many times. Usage: ./init-rules.sh
set -u
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
RULE="$ROOT/configs/rules/coding-style.md"
FAIL=()

say()  { echo "▶ $*"; }
ok()   { echo "  ✓ $*"; }
# Replace a file only if the content changed. Keep one backup.
put()  { # $1 = new content file, $2 = target
  mkdir -p "$(dirname "$2")"
  cmp -s "$1" "$2" && { ok "$2 unchanged"; return; }
  [ -f "$2" ] && cp "$2" "$2.bak.$(date +%s)"
  cp "$1" "$2" && ok "wrote $2"
}
# Remove the coding style block from a text file. Print the rest.
strip() { awk '/coding-style:start/{s=1} !s{print} /coding-style:end/{s=0}' "$1" 2>/dev/null | awk 'NF{for(;b>0;b--)print ""; print; next}{b++}'; }

TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
[ -f "$RULE" ] || { echo "  ✗ $RULE missing"; exit 1; }

say "coding style rule"
# Claude: replace the coding style block inside CLAUDE.md. Keep the rest.
mkdir -p ~/.claude; touch ~/.claude/CLAUDE.md
{ strip ~/.claude/CLAUDE.md; echo; echo '<!-- coding-style:start -->'; cat "$RULE"; echo '<!-- coding-style:end -->'; } > "$TMP/claude.md" \
  && put "$TMP/claude.md" ~/.claude/CLAUDE.md || { echo "  ✗ Failed: claude rule"; FAIL+=("claude rule"); }

echo
[ ${#FAIL[@]} -eq 0 ] && echo "OK: coding style rule is installed. Restart Claude Code." || { echo "NOT OK: ${FAIL[*]}"; exit 1; }
