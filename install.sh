#!/usr/bin/env bash
# Bootstrap: install chezmoi if missing, then init + apply this repo.
# New machine: copy ~/.config/chezmoi/key.txt (age key) there first, or secrets are skipped.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
KEY="$HOME/.config/chezmoi/key.txt"

if ! command -v chezmoi >/dev/null 2>&1; then
  if command -v brew >/dev/null 2>&1; then
    brew install chezmoi
  else
    sh -c "$(curl -fsLS https://get.chezmoi.io)" -- -b "$HOME/.local/bin"
    export PATH="$HOME/.local/bin:$PATH"
  fi
fi

# versioned git hooks (pre-commit regenerates the README tools table)
git -C "$REPO_DIR" config core.hooksPath .githooks

if [ -f "$KEY" ]; then
  chezmoi init --source "$REPO_DIR" --apply
else
  echo "[warn] age key not found at $KEY: skipping encrypted files (work secrets)." >&2
  echo "       Only needed on work machines. Copy the key there and run: chezmoi apply" >&2
  chezmoi init --source "$REPO_DIR" --apply --exclude=encrypted
fi
