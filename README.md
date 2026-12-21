# dotfiles

My workstation configuration files, kept in one repo and symlinked into their
real locations on the system.

## Structure

| Folder    | Config           | Symlinked to        |
| --------- | ---------------- | ------------------- |
| `neovim/` | Neovim config    | `~/.config/nvim`    |
| `tmux/`   | tmux config      | `~/.tmux.conf`      |
| `argus/`  | Argus config     | `init.lua`, `config.yaml`, `themes/` in `argus config dir` |

## Setup on a new machine

```sh
git clone git@github.com:ahmedsadman/dotfiles.git ~/dotfiles

# Back up anything already there, then symlink:
ln -s ~/dotfiles/neovim ~/.config/nvim
ln -s ~/dotfiles/tmux/dot_tmux.conf ~/.tmux.conf

# Argus: link items individually; the config dir also holds tokens and the DB.
ARGUS_DIR="$(argus config dir)"
for f in init.lua config.yaml themes; do ln -s ~/dotfiles/argus/$f "$ARGUS_DIR/$f"; done
```

Each config folder has a `DEPENDENCIES.md` listing the external tools it needs,
with per-OS install commands (macOS + Debian/Ubuntu). Install them by hand, or
point an AI coding agent at the file and let it detect the OS, check what is
missing, and install it.

Open Neovim once to let [lazy.nvim](https://github.com/folke/lazy.nvim) install
plugins.

Install [TPM](https://github.com/tmux-plugins/tpm) (tmux plugin manager), then
reload tmux:

```sh
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
tmux source-file ~/.tmux.conf
```

Inside a tmux session press `prefix + I` (capital i) to install the tmux
plugins (resurrect + continuum for session persistence across reboots).

## Adding a new config

1. Create a folder for the app and put its files inside.
2. Symlink the file/directory to where the app expects it.
3. Commit.
