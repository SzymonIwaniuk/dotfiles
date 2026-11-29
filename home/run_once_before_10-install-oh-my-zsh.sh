#!/bin/sh
# Install oh-my-zsh on fresh machines only. Never touches an existing install or ~/.zshrc.
[ -d "$HOME/.oh-my-zsh" ] && exit 0

if ! command -v git >/dev/null 2>&1 || ! command -v curl >/dev/null 2>&1; then
  echo "[warn] git and curl are required to install oh-my-zsh; skipping" >&2
  exit 0
fi

KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended \
  || echo "[warn] oh-my-zsh install failed" >&2
exit 0
