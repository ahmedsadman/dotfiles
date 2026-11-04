# tmux dependencies

External tools this tmux config needs beyond the config file itself.

## For an AI agent

If you are an AI coding agent pointed at this file, install the missing
dependencies for the current machine:

1. Detect the OS with `uname -s` (`Darwin` = macOS, `Linux` = check
   `/etc/os-release` for Debian/Ubuntu).
2. For each row in the table, run its **Check** command. If it succeeds the
   dep is present — skip it.
3. Install only the missing deps with the column for this OS (`brew` on macOS,
   `apt` on Debian/Ubuntu). Never reinstall what is already there.
4. After installing, run the **Post-install** steps below.

Only macOS and Debian/Ubuntu are covered here. On any other OS, tell the user
which deps are missing and let them install manually.

## Dependencies

| Dependency | Why                          | Check              | macOS (brew)       | Debian/Ubuntu (apt) |
| ---------- | ---------------------------- | ------------------ | ------------------ | ------------------- |
| tmux       | The terminal multiplexer     | `command -v tmux`  | `brew install tmux` | `apt install tmux`  |
| git        | Clones TPM and its plugins   | `command -v git`   | `brew install git` | `apt install git`   |
| fzf        | Worktree picker (prefix `W`) | `command -v fzf`   | `brew install fzf` | `apt install fzf`   |

The resurrect and continuum plugins are pure tmux — no extra external tools.
The worktree picker (`scripts/worktree-picker.sh`) expects this repo at
`~/dotfiles` and opens `nvim` + `claude`, so both should be on `PATH`.

## Post-install

1. Install [TPM](https://github.com/tmux-plugins/tpm) (the plugin manager):

   ```sh
   git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
   ```

2. Reload the config: `tmux source-file ~/.tmux.conf`.
3. Inside a tmux session press `prefix + I` (capital i) to install the plugins
   (resurrect + continuum).
