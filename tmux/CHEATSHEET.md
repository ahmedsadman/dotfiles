# tmux Cheatsheet

Quick reference for this config. **Prefix = `C-a`** (Ctrl+a).

Notation: `C-x` = Ctrl+x, `M-x` = Alt/Option+x. "prefix" = press `C-a`,
release, then the next key. Keys marked *(repeatable)* can be repeated
without re-pressing the prefix.

Send a literal `C-a` to the app (shell start-of-line, etc.): `C-a C-a`.

## Panes — Navigation

| Key | Action |
|-----|--------|
| `C-h` / `C-j` / `C-k` / `C-l` | Move left/down/up/right — **no prefix**, glides across vim splits + tmux panes |
| prefix `h` / `j` / `k` / `l` | Select pane left/down/up/right |

## Panes — Splits

Splits open in the current pane's directory.

| Key | Action |
|-----|--------|
| prefix `\` | Split side-by-side (vertical divider) |
| prefix `\|` | Split side-by-side, full width |
| prefix `-` | Split stacked (top/bottom) |
| prefix `_` | Split stacked, full height |

## Panes — Resize, Zoom, Kill

| Key | Action |
|-----|--------|
| prefix `M-h` / `M-l` | Resize left/right by 10 cols *(repeatable)* |
| prefix `M-j` / `M-k` | Resize down/up by 5 rows *(repeatable)* |
| prefix `z` | Zoom / unzoom pane (toggle fullscreen) |
| prefix `x` | Kill pane |
| prefix `{` / `}` | Swap pane with previous / next |
| prefix `Space` | Cycle pane layouts |

> Alt/Option resize needs iTerm "Left Option key = Esc+"
> (Settings > Profiles > Keys), else Alt is dead.

## Windows

| Key | Action |
|-----|--------|
| prefix `c` | New window |
| prefix `,` | Rename window |
| prefix `&` | Kill window |
| prefix `n` / `p` | Next / previous window |
| prefix `0`–`9` | Jump to window by index |
| prefix `w` | Window list (picker) |
| prefix `<` / `>` | Shove current window left / right *(repeatable)* |
| prefix `W` | Git worktree picker — jump to its window, or open a new `nvim \| claude` window in it |

## Sessions

| Key | Action |
|-----|--------|
| prefix `d` | Detach from session |
| prefix `s` | Session list (picker) |
| prefix `$` | Rename session |
| prefix `(` / `)` | Previous / next session |

## Copy Mode (vi keys)

| Key | Action |
|-----|--------|
| prefix `[` | Enter copy / scroll mode |
| `q` | Quit copy mode |
| `v` | Begin selection |
| `y` | Copy selection and exit |
| `/` / `?` | Search forward / backward |
| `n` / `N` | Next / previous search match |
| `C-h` / `C-j` / `C-k` / `C-l` | Move between panes while in copy mode |
| prefix `]` | Paste buffer |

## Misc

| Key | Action |
|-----|--------|
| prefix `C-l` | Clear screen (native `C-l` is remapped to "move right") |
| prefix `?` | List all key bindings |
| prefix `:` | Command prompt |
| prefix `t` | Big clock |
| prefix `r` | *(no custom reload bind — use `tmux source ~/.tmux.conf`)* |

## Session Persistence (resurrect + continuum)

Layouts auto-save every 15 min and auto-restore when the tmux server
starts (e.g. first terminal after reboot). Manual controls:

| Key | Action |
|-----|--------|
| prefix `C-s` | Save environment now |
| prefix `C-r` | Restore last saved environment |
| prefix `I` | Install / update plugins (TPM) |

Neovim state restores automatically: resurrect relaunches `nvim`, and
persistence.nvim reopens that directory's session. No manual setup.

## Status Bar Badges (right side)

| Badge | Meaning |
|-------|---------|
| `TMUX` (cyan) | Default state |
| `PREFIX` (blue) | Prefix armed, waiting for next key |
| `COPY` (yellow) | Pane in copy / scroll mode |
| `SYNC` (red) | `synchronize-panes` on — typing goes to ALL panes |

Mouse is **on**: click to select panes/windows, drag borders to resize,
scroll to enter copy mode.
