# dotfiles

Managed with [chezmoi](https://www.chezmoi.io/).

<!-- BEGIN_TOOLS -->
| Tool | Repo | Description |
|---|---|---|
| chezmoi | [twpayne/chezmoi](https://github.com/twpayne/chezmoi) | Manage your dotfiles across multiple diverse machines, securely. |
| age | [FiloSottile/age](https://github.com/FiloSottile/age) | A simple, modern and secure encryption tool (and Go library) with small explicit keys, no config options, and UNIX-style composability. |
| ghostty | [ghostty-org/ghostty](https://github.com/ghostty-org/ghostty) | Ghostty is a fast, feature-rich, and cross-platform terminal emulator that uses platform-native UI and GPU acceleration. |
| oh-my-zsh | [ohmyzsh/ohmyzsh](https://github.com/ohmyzsh/ohmyzsh) | A delightful, community-driven framework for managing your zsh configuration. |
| git (omz plugin) | [ohmyzsh/ohmyzsh](https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/git) | Provides many aliases and a few useful functions. |
| kubectl (omz plugin, work) | [ohmyzsh/ohmyzsh](https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/kubectl) | Adds completion for the Kubernetes cluster manager, as well as some aliases for common kubectl commands. |
| kube-ps1 (omz plugin, work) | [jonmosco/kube-ps1](https://github.com/jonmosco/kube-ps1) | Kubernetes prompt info for bash, fish, and zsh |
| k9s (work) | [derailed/k9s](https://github.com/derailed/k9s) | Kubernetes CLI To Manage Your Clusters In Style! |
| direnv (work) | [direnv/direnv](https://github.com/direnv/direnv) | Loads and unloads environment variables depending on the current directory. |
| yazi | [sxyazi/yazi](https://github.com/sxyazi/yazi) | Blazing fast terminal file manager written in Rust, based on async I/O. |
| glow | [charmbracelet/glow](https://github.com/charmbracelet/glow) | Render markdown on the CLI, with pizzazz! |
| glow.nvim | [ellisonleao/glow.nvim](https://github.com/ellisonleao/glow.nvim) | A markdown preview directly in your neovim. |
| tealdeer | [tealdeer-rs/tealdeer](https://github.com/tealdeer-rs/tealdeer) | A very fast implementation of tldr in Rust. |
| tmux | [tmux/tmux](https://github.com/tmux/tmux) | A terminal multiplexer: it enables a number of terminals to be created, accessed, and controlled from a single screen. |
<!-- END_TOOLS -->

## Installation

```sh
# copy the age key from another machine first (needed for secrets)
mkdir -p ~/.config/chezmoi && cp key.txt ~/.config/chezmoi/key.txt && chmod 600 ~/.config/chezmoi/key.txt

git clone https://github.com/SzymonIwaniuk/dotfiles ~/personal/dotfiles
~/personal/dotfiles/install.sh
```

Without the key, `install.sh` skips encrypted files; copy the key later and run `chezmoi apply`.

`chezmoi init` asks once: **Is this a work machine?** Answer `true` only on work machines. Work-only files (`~/.zshrc.work`, `~/.gitconfig.work`, `~/.zsh_secrets_work`) and packages (direnv, kubectl) are skipped otherwise, so personal machines have no Remitly config or `forge` errors. Change the answer later with `chezmoi init --prompt`.

## Update

```sh
chezmoi update    # git pull + apply
```

## Secrets

`~/.zsh_secrets_work` (work machines only) is age-encrypted in the repo and sourced from `.zshrc.work`. The private key lives at `~/.config/chezmoi/key.txt` and is never committed.

```sh
chezmoi edit ~/.zsh_secrets_work    # edit decrypted, re-encrypts on save
```
