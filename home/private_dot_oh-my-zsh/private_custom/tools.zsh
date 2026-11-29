# Auto-sourced by oh-my-zsh (custom/*.zsh).

# yazi: `y` opens yazi and cd's the shell to the last directory on quit
function y() {
  local tmp cwd
  tmp="$(mktemp -t yazi-cwd.XXXXXX)"
  yazi "$@" --cwd-file="$tmp"
  cwd="$(<"$tmp")"
  [ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && builtin cd -- "$cwd"
  rm -f -- "$tmp"
}

# glow: render markdown in the terminal
alias md='glow'
