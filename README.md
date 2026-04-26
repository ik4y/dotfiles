# dotfiles

Personal zsh + starship + kitty + git config. XDG-clean: nothing lives in `$HOME`
except the one file zsh hard-codes (`~/.zshenv`), which only sets `ZDOTDIR` and
delegates to `$XDG_CONFIG_HOME/zsh/.zshenv`.

## Layout

```
dotfiles/
├── zsh/
│   ├── zshenv          → ~/.zshenv                          (XDG bootstrap)
│   ├── .zshenv         → ~/.config/zsh/.zshenv              (env vars)
│   ├── .zshrc          → ~/.config/zsh/.zshrc               (interactive)
│   └── aliases.zsh     → ~/.config/zsh/aliases.zsh
├── starship/
│   └── starship.toml   → ~/.config/starship.toml            (Tokyo Night)
├── kitty/
│   └── kitty.conf      → ~/.config/kitty/kitty.conf         (Tokyo Night)
├── git/
│   ├── config          → ~/.config/git/config               (aliases + sane defaults)
│   ├── config-work     → ~/.config/git/config-work
│   └── ignore          → ~/.config/git/ignore               (global gitignore)
└── install.sh          (idempotent symlink installer)
```

## Install

```sh
git clone <this-repo> ~/dotfiles
~/dotfiles/install.sh
exec zsh
```

The installer backs up any existing non-symlink files it would overwrite
(suffix: `.pre-dotfiles.<timestamp>`).

## Dependencies

| Tool                   | Install (Ubuntu)                              |
|------------------------|-----------------------------------------------|
| zsh                    | `sudo apt install zsh && chsh -s $(which zsh)` |
| starship               | `curl -sS https://starship.rs/install.sh \| sh` |
| kitty                  | `sudo apt install kitty`                      |
| zsh-autosuggestions    | `sudo apt install zsh-autosuggestions`        |
| zsh-syntax-highlighting| `sudo apt install zsh-syntax-highlighting`    |
| pfetch                 | `sudo apt install pfetch`                     |
| JetBrainsMono Nerd Font| Download from nerdfonts.com → `~/.local/share/fonts`, then `fc-cache -f` |

## Features

- **XDG Base Directory layout** — `$HOME` stays clean. Configs in `~/.config`,
  cache in `~/.cache`, state (history files) in `~/.local/state`.
- **Tokyo Night** colorscheme everywhere (terminal, prompt).
- **Vim mode** with mode-aware prompt character (green `❯` insert,
  yellow `❮` normal, purple/orange for replace/visual).
- **Git integration** in prompt: branch, ahead/behind, dirty/staged counts.
- **Git aliases** — `g`, `gst`, `gco`, `gcb`, `gp`, `gpl`, `glog`, etc. plus
  matching `git s`, `git lg` aliases inside git itself.
- **pfetch** runs on shell startup.
- **History** stored at `$XDG_STATE_HOME/zsh/history`; shared across sessions,
  duplicates collapsed.

## Notes on XDG migration

Some tools store state at legacy paths (`~/.nvm`, `~/.pyenv`). Migrating their
data is risky; the env vars in `.zshenv` keep them at their current locations.
If you start fresh, set `NVM_DIR=$XDG_DATA_HOME/nvm` etc. before installing.
