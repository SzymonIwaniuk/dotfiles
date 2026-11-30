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

- zsh: oh-my-zsh theme, plugins, aliases, and a separate work-only config
- git: shared config, with a work-only include
- ghostty: theme
- neovim: kickstart.nvim fork, pulled in as a chezmoi external
- yazi, glow, tealdeer, k9s: tool configs
- chezmoi: templates per OS, work flag, encrypted secrets, install scripts

---

## Tools configured by these dotfiles

- zsh
- oh-my-zsh
- git
- ghostty
- neovim
- yazi
- glow
- tealdeer
- k9s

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

Optional
- direnv
- kubectl
- kube-ps1
- k9s
- helm
- terraform
- terraform-docs

---

## Highlights

- One flag separates work from personal machines
  - `chezmoi init` asks once whether this is a work machine. Work-only files (`~/.zshrc.work`, `~/.gitconfig.work`, `~/.zsh_secrets_work`) and packages are skipped otherwise, so personal machines get a clean shell with no missing-command errors.

- Secrets stay out of git in plain text
  - Work secrets are age-encrypted in the repo. The private key lives only on the machine, at `~/.config/chezmoi/key.txt`.

- Safe, repeatable installs
  - Packages are listed in `home/.chezmoidata/packages.toml`. The installer only installs what is missing, so `chezmoi apply` never upgrades existing packages.

---

## Installation

Clone the repository and run `install.sh`. It installs chezmoi if needed, then initializes and applies everything.

```sh
mkdir -p ~/.config/chezmoi && cp key.txt ~/.config/chezmoi/key.txt && chmod 600 ~/.config/chezmoi/key.txt

git clone https://github.com/SzymonIwaniuk/dotfiles ~/personal/dotfiles
~/personal/dotfiles/install.sh
```

What it does:
- Installs chezmoi and the packages for your OS.
- Asks once whether this is a work machine (change later with `chezmoi init --prompt`).
- Installs oh-my-zsh if it is missing.
- Applies the configs and clones the neovim config.

Without the age key, encrypted files are skipped. Copy the key later and run `chezmoi apply`.

---

## Update

```sh
chezmoi update    # git pull + apply
```

---

## Secrets

```sh
chezmoi edit ~/.zsh_secrets_work    # edit decrypted, re-encrypts on save
```

---

## Contributing / Personalization

These dotfiles are opinionated but meant to be readable. Fork or copy what you need, and keep machine-specific values out of version control.
