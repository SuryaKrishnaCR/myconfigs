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
- `vscode/`
  - `settings.json` — default VS Code profile
  - `profiles/flutter/settings.json` — `flutter` profile
  - `profiles/golang/settings.json` — `golang` profile
  - `extensions.txt` — installed extension IDs (install with `xargs -n1 code --install-extension < vscode/extensions.txt`)
- `wezterm/.wezterm.lua` — Wezterm config (WSL:Ubuntu, JetBrains Mono / Cascadia Code, charcoal palette)

## Not included

- `~/.config/byobu/` and `~/.config/ghostty/` (excluded by choice)
- VS Code `Java` profile (excluded by choice)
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

# wezterm
cp -a wezterm/.wezterm.lua ~/.wezterm.lua

# vscode (Windows: %APPDATA%\Code\User, macOS: ~/Library/Application Support/Code/User)
cp -a vscode/settings.json ~/.config/Code/User/settings.json
# for extra profiles, create VS Code profiles named "flutter" and "golang" first,
# then copy each into the profile's settings.json
```

## Machine-specific values to review on a new laptop

- `.gitconfig` (name/email) and any absolute paths in `.zshrc`
- `vscode/settings.json` and profile settings contain Windows-specific keys
  (`terminal.integrated.defaultProfile.windows`, `terminal.integrated.profiles.windows`,
  `window.dialogStyle`) and an absolute Flutter SDK path (`dart.flutterSdkPath` in
  `profiles/flutter/settings.json`), plus the `iA Writer Mono S` font
- `.wezterm.lua` references `WSL:Ubuntu` and Windows-specific window decorations
  (`config.win32_system_backdrop = "Mica"`, `integrated_title_button_style = "Windows"`);
  adjust these if the new laptop isn't Windows + WSL
