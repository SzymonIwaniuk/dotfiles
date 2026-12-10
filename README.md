# dotfiles - my terminal setup, managed with chezmoi.

A terminal-centered development environment built around:
- ghostty (fast, gpu-accelerated terminal emulator)
- zsh
- neovim (modal editor configured in Lua)
- chezmoi (cross machine dotfiles manager)

These dotfiles aim for a minimal, keyboard-first workflow with sensible defaults, where a fresh machine goes from empty to ready with a single command.

---

- Supported and tested on:
  - macOS
- Package setup is also written for Linux (Homebrew or pacman) but not tested yet.

---

## Key components

- zsh: oh-my-zsh theme, plugins, aliases
- git: shared config
- ghostty: colours from the shared palette, split divider
- colours: one palette for every tool in `home/.chezmoidata/palette.toml` (nvim keeps a copy in `lua/custom/palette.lua`)
- tmux: status bar colours
- neovim: kickstart.nvim fork, pulled in as a chezmoi external
- yazi, glow, tealdeer: tool configs
- chezmoi: templates per OS, install scripts

---

## Tools configured by these dotfiles

- zsh
- oh-my-zsh
- git
- ghostty
- neovim
- yazi
- tmux
- glow
- tealdeer

## Additional tools used

- tmux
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

---

## Highlights

- Safe, repeatable installs
  - Packages are listed in `home/.chezmoidata/packages.toml`. The installer only installs what is missing, so `chezmoi apply` never upgrades existing packages.

---

## Installation

Clone the repository and run `install.sh`. It installs chezmoi if needed, then initializes and applies everything.

```sh
git clone https://github.com/SzymonIwaniuk/dotfiles ~/personal/dotfiles
~/personal/dotfiles/install.sh
```

What it does:
- Installs chezmoi and the packages for your OS.
- Installs oh-my-zsh if it is missing.
- Applies the configs and clones the neovim config.

---

## Update

```sh
chezmoi update    # git pull + apply
```

---

## Contributing / Personalization

These dotfiles are opinionated but meant to be readable. Fork or copy what you need, and keep machine-specific values out of version control.
