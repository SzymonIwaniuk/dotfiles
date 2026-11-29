#!/bin/sh
# Fetch the tldr page cache once after tealdeer is installed.
export TEALDEER_CONFIG_DIR="$HOME/.config/tealdeer"
command -v tldr >/dev/null 2>&1 && { tldr --update || true; }
exit 0
