# dotfiles managed with chezmoi.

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

## Update

```sh
chezmoi update    # git pull + apply
```

---

## Contributing / Personalization

These dotfiles are opinionated but meant to be readable. Fork or copy what you need, and keep machine-specific values out of version control.
