# myconfigs

Personal terminal and editor configuration files for setting up a new laptop.

## What's included

- `zsh/`
  - `.zshrc`
  - `.p10k.zsh` (Powerlevel10k config referenced by `.zshrc`)
- `git/`
  - `.gitconfig`
- `config/nvim/` — Neovim (LazyVim-based) config
- `config/tmux/` — tmux config
- `config/lazygit/` — lazygit config
- `config/btop/` — btop config
- `config/htop/` — htop config
- `config/opencode/` — OpenCode config (agents, commands, skills, `opencode.json`, `cli.json`)

## Not included

- `~/.config/byobu/` and `~/.config/ghostty/` (excluded by choice)
- Wezterm config: no `~/.config/wezterm` or `~/.wezterm.lua` was found on this machine
- Secrets: `~/.config/opencode/service.json` was intentionally not copied

## Restore (manual)

Copy or symlink files to their usual locations:

```sh
# zsh
cp -a zsh/.zshrc ~/.zshrc
cp -a zsh/.p10k.zsh ~/.p10k.zsh

# git
cp -a git/.gitconfig ~/.gitconfig

# config dirs
mkdir -p ~/.config
cp -a config/nvim ~/.config/nvim
cp -a config/tmux ~/.config/tmux
cp -a config/lazygit ~/.config/lazygit
cp -a config/btop ~/.config/btop
cp -a config/htop ~/.config/htop
cp -a config/opencode ~/.config/opencode
```

Review paths/usernames inside configs (for example `.gitconfig` and any absolute paths in `.zshrc`) before using on a new machine.
