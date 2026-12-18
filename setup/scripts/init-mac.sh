#!/usr/bin/env bash
# Set up a Mac (new or already in use). Safe to run many times. Usage: ./init-mac.sh
set -u
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
FAIL=()

say()  { echo "▶ $*"; }
ok()   { echo "  ✓ $*"; }
run()  { "$@" || { echo "  ✗ Failed: $*"; FAIL+=("$*"); }; }
formula() { say "$1"; brew list --formula "$1" >/dev/null 2>&1 && ok "already installed" || run brew install "$1"; }
cask()    { say "$1"; brew list --cask "$1"    >/dev/null 2>&1 && ok "already installed" || run brew install --cask "$1"; }

say "Homebrew"
command -v brew >/dev/null && ok "already installed" || run /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
[ -x /opt/homebrew/bin/brew ] && eval "$(/opt/homebrew/bin/brew shellenv)"
export PATH="$HOME/.local/bin:$PATH"

say "uv"
command -v uv >/dev/null && ok "already installed" || { run sh -c "curl -LsSf https://astral.sh/uv/install.sh | sh"; run uv tool update-shell; }

say "nvm"
[ -s "$HOME/.nvm/nvm.sh" ] && ok "already installed" || { touch ~/.zshrc; run bash -c "curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.42.0/install.sh | bash"; }

say "node (LTS)"
export NVM_DIR="$HOME/.nvm"
set +u; . "$NVM_DIR/nvm.sh"; set -u   # nvm does not work with "set -u"
command -v node >/dev/null && ok "already installed" || { run nvm install --lts; run nvm alias default 'lts/*'; }

say "brew bundle"
run brew bundle --file "$ROOT/Brewfile"

say "hf (Hugging Face CLI)"
command -v hf >/dev/null && ok "already installed" || run uv tool install huggingface_hub
pull() { [ -d ~/.omlx/models/"$1" ] && ok "$1 already installed" || run hf download "$1" --local-dir ~/.omlx/models/"$1"; }

say "omlx models (only if RAM is 8 GB or more)"
if [ "$(( $(sysctl -n hw.memsize) / 1073741824 ))" -ge 8 ]; then
  for M in dolphin3.0-llama3.2-3B-4Bit Llama-3.2-3B-Instruct-4bit Qwen2.5-Coder-3B-Instruct-4bit gemma-3-1b-it-4bit Qwen3.5-4B-4bit; do
    pull "mlx-community/$M"
  done
else ok "skipped: less than 8 GB RAM"; fi

say "deepseek-r1 (only the largest size that fits in RAM)"
GB=$(( $(sysctl -n hw.memsize) / 1073741824 )); M=""
for T in 6:Qwen-1.5B 8:Qwen-7B 16:Qwen-14B 32:Qwen-32B 64:Llama-70B; do
  [ "$GB" -gt "${T%%:*}" ] && M="mlx-community/DeepSeek-R1-Distill-${T#*:}-4bit"
done
[ -z "$M" ] && ok "skipped: 6 GB RAM or less" || pull "$M"

# Kali-style tools that Homebrew supports. Kali-only tools are not on Homebrew.
for F in nmap masscan zmap netcat socat tcpdump wireshark sslscan testssl \
  hydra medusa john-jumbo hashcat crunch fcrackzip aircrack-ng bettercap ettercap \
  sqlmap nikto gobuster ffuf nuclei amass subfinder httpx theharvester \
  binwalk foremost radare2 ghidra exploitdb; do formula "$F"; done
for C in wireshark-app burp-suite zap metasploit mitmproxy; do cask "$C"; done

say "python 3.12"
run uv python install 3.12

say "mempalace"
uv tool list | grep -q '^mempalace ' && ok "already installed" || run uv tool install mempalace
say "mempalace skills"
[ -d ~/.claude/skills/mempalace ] && ok "already installed" || run npx skills add MemPalace/mempalace

say "mempalace config (rules, hooks, MCP, git ignore)"
run bash "$ROOT/scripts/init-mempalace.sh"

say "coding style rule (Claude)"
run bash "$ROOT/scripts/init-rules.sh"

say "load env.zsh in ~/.zshrc"
SOURCE_LINE="source \"$ROOT/scripts/env.zsh\""
touch ~/.zshrc
grep -qxF "$SOURCE_LINE" ~/.zshrc && ok "already added" || { echo "$SOURCE_LINE" >> ~/.zshrc; ok "added"; }

echo
if [ ${#FAIL[@]} -eq 0 ]; then echo "OK: Mac is ready. Restart Claude Code and the terminal."
else echo "NOT OK: ${#FAIL[@]} problem(s)."; printf ' - %s\n' "${FAIL[@]}"; fi
