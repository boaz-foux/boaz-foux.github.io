# Shell setup. Sourced from ~/.zshrc by scripts/init-mac.sh.
[ -x /opt/homebrew/bin/brew ] && eval "$(/opt/homebrew/bin/brew shellenv)"
export PATH="$HOME/.local/bin:$PATH"
command -v starship >/dev/null && eval "$(starship init zsh)"

# Node: load nvm.
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"

# Python: keep the venv inside the project. Never write to the global Python.
export UV_PROJECT_ENVIRONMENT=.venv
export PIP_REQUIRE_VIRTUALENV=true
export PYTHONDONTWRITEBYTECODE=1

# Python: create and activate a venv. Usage: venv [python-version]
venv() { uv venv ${1:+--python "$1"} && . .venv/bin/activate; }
alias activate='. .venv/bin/activate'

# Python: activate .venv when you enter a folder. Deactivate when you leave.
auto_venv() {
  if [ -f .venv/bin/activate ]; then . .venv/bin/activate
  elif [ -n "$VIRTUAL_ENV" ] && [[ $PWD != ${VIRTUAL_ENV:h}* ]]; then deactivate
  fi
}
autoload -U add-zsh-hook && add-zsh-hook chpwd auto_venv && auto_venv

say() { echo "▶ $*"; }
ok()  { echo "  ✓ $*"; }
bad() { echo "  ✗ $*"; }

ENV_TMP="${0:A:h:h}/.tmp"

# Open a new Chrome with a debug port. Chrome 136+ needs a non-default profile.
chrome_debug() {
  open -n -a "Google Chrome" --args --remote-debugging-port=9222 --user-data-dir="$ENV_TMP/chrome-debug"
}

# Open a new Chrome with web security off. Use it for local tests only.
chrome_insecure() {
  open -n -a "Google Chrome" --args --disable-site-isolation-trials --disable-web-security --user-data-dir="$ENV_TMP/chrome-insecure"
}

alias CHROME_DEBUG=chrome_debug
alias CHROME_INSECURE=chrome_insecure
