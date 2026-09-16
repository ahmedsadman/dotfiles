# dotfiles

My workstation configuration files, kept in one repo and symlinked into their
real locations on the system.

## Structure

| Folder    | Config           | Symlinked to        |
| --------- | ---------------- | ------------------- |
| `neovim/` | Neovim config    | `~/.config/nvim`    |
| `tmux/`   | tmux config      | `~/.tmux.conf`      |

## Setup on a new machine

```sh
git clone git@github.com:ahmedsadman/dotfiles.git ~/dotfiles

# Back up anything already there, then symlink:
ln -s ~/dotfiles/neovim ~/.config/nvim
ln -s ~/dotfiles/tmux/tmux.conf ~/.tmux.conf
```

Open Neovim once to let [lazy.nvim](https://github.com/folke/lazy.nvim) install
plugins. Reload tmux with `tmux source-file ~/.tmux.conf`.

## Adding a new config

1. Create a folder for the app and put its files inside.
2. Symlink the file/directory to where the app expects it.
3. Commit.
