#!/usr/bin/env bash
# Wire MemPalace into Claude Code. Safe to run many times. Usage: ./init-mempalace.sh
set -u
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
CFG="$ROOT/configs/mempalace"
BIN="$HOME/.local/bin"
HOST="$(hostname -s | tr '[:upper:]' '[:lower:]')"
FAIL=()

# Print one line per step.
say()  { echo "▶ $*"; }
ok()   { echo "  ✓ $*"; }
# Run a command. Save the failure. Continue.
run()  { "$@" || { echo "  ✗ Failed: $*"; FAIL+=("$*"); }; }
# Replace a file only if the content changed. Keep one backup.
put()  { # $1 = new content file, $2 = target
  mkdir -p "$(dirname "$2")"
  cmp -s "$1" "$2" && { ok "$2 unchanged"; return; }
  [ -f "$2" ] && cp "$2" "$2.bak.$(date +%s)"
  cp "$1" "$2" && ok "wrote $2"
}
# Remove the MemPalace blocks from a text file. Print the rest.
strip() { awk '/(mempalace-shared-brain|mempalace-search-first):start/{s=1} !s{print} /(mempalace-shared-brain|mempalace-search-first):end/{s=0}' "$1" 2>/dev/null | awk 'NF{for(;b>0;b--)print ""; print; next}{b++}'; }

export PATH="$BIN:$PATH"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT

say "requirements"
command -v mempalace >/dev/null && ok "mempalace" || { echo "  ✗ mempalace missing. Run ./init-mac.sh first."; exit 1; }
command -v jq >/dev/null && ok "jq" || { command -v brew >/dev/null && run brew install jq || { echo "  ✗ jq missing. Install jq."; exit 1; }; }

say "git ignore for mempalace files"
mkdir -p ~/.config/git && touch ~/.config/git/ignore
for f in mempalace.yaml entities.json; do
  grep -qxF "$f" ~/.config/git/ignore && ok "$f already ignored" || { echo "$f" >> ~/.config/git/ignore; ok "ignored $f"; }
done

say "helper scripts"
mkdir -p "$BIN"
for s in mempalace-autoinit mempalace-remind; do
  chmod +x "$CFG/$s" && ln -sfn "$CFG/$s" "$BIN/$s" && ok "linked $s" || { echo "  ✗ Failed: $s"; FAIL+=("$s"); }
done

say "rules (host: $HOST)"
SEARCH_FIRST=$'\n<!-- mempalace-search-first:start -->\n## MemPalace search first\n\n- Before every answer, run `mempalace_search` with the key terms of the user request.\n- Use the results if they are relevant. If they are not relevant, ignore them.\n<!-- mempalace-search-first:end -->'
# Claude: replace the MemPalace block inside CLAUDE.md. Keep the rest.
touch ~/.claude/CLAUDE.md 2>/dev/null || { mkdir -p ~/.claude; touch ~/.claude/CLAUDE.md; }
{ strip ~/.claude/CLAUDE.md; echo; mempalace rules --host "$HOST" --harness claude --project project; echo "$SEARCH_FIRST"; } > "$TMP/claude.md" \
  && put "$TMP/claude.md" ~/.claude/CLAUDE.md || { echo "  ✗ Failed: claude rule"; FAIL+=("claude rule"); }

say "MCP server"
MCP="$BIN/mempalace-mcp"
[ -x "$MCP" ] && ok "$MCP exists" || { echo "  ✗ $MCP missing"; FAIL+=("mempalace-mcp"); }
if command -v claude >/dev/null; then
  claude mcp list 2>/dev/null | grep -q '^mempalace' && ok "claude mcp already added" || run claude mcp add mempalace -s user -- "$MCP"
else ok "claude not installed, skipped"; fi

say "hooks"
# Claude: run autoinit at session start. Print a reminder at every prompt.
[ -f ~/.claude/settings.json ] || { mkdir -p ~/.claude; echo '{}' > ~/.claude/settings.json; }
jq --arg a "$BIN/mempalace-autoinit" --arg r "$BIN/mempalace-remind" '
  def has($e; $n): any($e[]?.hooks[]?; (.command // "") | contains($n));
  .hooks.SessionStart    = (.hooks.SessionStart    // []) |
  .hooks.UserPromptSubmit = (.hooks.UserPromptSubmit // []) |
  (if has(.hooks.SessionStart; "mempalace-autoinit") then . else
     .hooks.SessionStart += [{matcher:"^(startup|resume|clear|compact|fork)$",hooks:[{type:"command",command:$a,timeout:10}]}] end) |
  (if has(.hooks.UserPromptSubmit; "mempalace-remind") then . else
     .hooks.UserPromptSubmit += [{hooks:[{type:"command",command:$r,timeout:5}]}] end)' ~/.claude/settings.json > "$TMP/settings.json" \
  && put "$TMP/settings.json" ~/.claude/settings.json || { echo "  ✗ Failed: claude hooks"; FAIL+=("claude hooks"); }

say "check"
run mempalace status >/dev/null

echo
if [ ${#FAIL[@]} -eq 0 ]; then
  echo "OK: MemPalace is wired in. Restart Claude Code."
else
  echo "NOT OK: ${#FAIL[@]} problem(s)."
  printf ' - %s\n' "${FAIL[@]}"
  echo "Fix the problems. Run ./init-mempalace.sh again."
fi
