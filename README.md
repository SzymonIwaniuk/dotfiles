# dotfiles managed with chezmoi.
<img width="1852" height="1226" alt="Screenshot 2026-12-10 at 22 31 08" src="https://github.com/user-attachments/assets/ff404dca-2fc2-439b-9f8e-483ab274957f" />

## Tools

- zsh
- oh-my-zsh
- git
- ghostty
- neovim
- yazi
- tmux
- glow
- tealdeer
- gh
- jq
- ripgrep
- tree
- watch
- uv
- mise
- tree-sitter-cli
- node
- go

## Installation

Clone the repository and run `install.sh`. It installs chezmoi if needed, then initializes and applies everything.

```sh
git clone https://github.com/SzymonIwaniuk/dotfiles ~/personal/dotfiles
~/personal/dotfiles/install.sh
```

## Loop note (macOS)

`loop` opens a small floating note with a checklist for coding interviews. ctrl+opt+M hides or shows it, `loop quit` stops it. The text comes from `~/personal/quant-prep/content/loop.json`.

## Update

```sh
chezmoi update    # git pull + apply
```

---

## Contributing / Personalization

These dotfiles are opinionated but meant to be readable. Fork or copy what you need, and keep machine-specific values out of version control.
