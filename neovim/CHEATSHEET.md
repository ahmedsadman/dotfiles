# Neovim Cheatsheet

Quick reference for this config. Leader = `Space`, localleader = `\`.

Only custom keymaps and notable plugin defaults are listed. Standard Vim
motions are omitted.

Key notation: `<cr>` = Enter, `<esc>` = Escape, `<C-x>` = Ctrl+x.

## General / Editing

| Key | Action |
|-----|--------|
| `jj` | Exit insert mode (insert) |
| `<leader>d` | Show diagnostic float (line under cursor) |
| `<leader>z` | Toggle all folds open/closed |

## Copy / Paste (clipboard)

Vim registers are decoupled from the system clipboard (`clipboard = ""`).
Plain `y` / `d` / `p` stay inside nvim, so deletes never clobber what you
copied elsewhere. Use the `<leader>` variants to cross the nvim ↔ external
boundary.

| Key | Action |
|-----|--------|
| `y` / `d` / `p` | Yank / delete / paste within nvim only (registers) |
| `p` | (visual) Paste over selection, keep register for repeated pastes |
| `<leader>y` | (normal/visual) Yank to system clipboard — nvim → external |
| `<leader>Y` | Yank line to system clipboard |
| `<leader>p` | (normal/visual) Paste from system clipboard — external → nvim |
| `<leader>P` | Paste before cursor from system clipboard |
| `<C-r>+` | (insert) Insert system clipboard contents |
| `Cmd+V` | (insert) Terminal paste of external clipboard |

## File Explorer (neo-tree)

| Key | Action |
|-----|--------|
| `<leader>e` | Toggle neo-tree |
| `<leader>o` | Focus neo-tree |

## Find / Search (telescope)

| Key | Action |
|-----|--------|
| `<leader>ff` | Find files |
| `<leader>fg` | Live grep (project-wide) |
| `<leader>fb` | Open buffers |
| `<leader>fh` | Help tags |
| `<leader>/` | Fuzzy search in current buffer |

## LSP

Buffer-local; active only when a language server is attached.

| Key | Action |
|-----|--------|
| `grd` | Go to definition (telescope) |
| `grr` | References (telescope) |
| `gri` | Implementations (telescope) |
| `grt` | Type definition (telescope) |
| `grs` | Document symbols (telescope) |
| `grn` | Rename symbol |
| `gra` | Code action |
| `K` | Hover docs |

## Sessions (persistence.nvim)

Sessions auto-save on quit and auto-restore per directory when you open a
bare `nvim` (no file arg). Manual controls:

| Key | Action |
|-----|--------|
| `<leader>qs` | Restore session for cwd |
| `<leader>ql` | Restore last session |
| `<leader>qd` | Stop saving this session |

## Git — Hunks & Blame (gitsigns)

| Key | Action |
|-----|--------|
| `]c` | Next hunk (native jump in diff mode) |
| `[c` | Previous hunk (native jump in diff mode) |
| `<leader>gb` | Blame current line (full popup) |
| `<leader>gB` | Toggle inline line blame |
| `<leader>gp` | Preview hunk |

## Git — Diffview

| Key | Action |
|-----|--------|
| `<leader>gd` | Open diff of working changes |
| `<leader>gm` | Diff branch vs upstream base (net diff) |
| `<leader>gM` | Branch commits (log + per-commit diff) |
| `<leader>gc` | Close diffview |
| `<leader>gh` | File history (current file) |
| `<leader>gH` | Repo history |

Inside a diffview:

| Key | Action |
|-----|--------|
| `<cr>` | (file panel) Open diff and focus it |
| `<leader>o` | Focus the file panel |
| `R` | Refresh: working panel rescans changes; commit panel reloads commits from HEAD |
| `gf` | Open the real file at this line (previous tab) |
| `<C-w>gf` | Open the real file in a new tab |
| `<C-w><C-f>` | Open the real file in a split |
| `gt` / `gT` | Switch tabpages (return to diffview after `gf`) |
| `g?` | Diffview built-in help (all keymaps) |

> LSP and `<leader>/` do not work inside diff buffers. Use `gf` to jump
> into the real file, then use LSP / search there.

## Git — Open on GitHub (snacks gitbrowse)

Works in normal mode (cursor line) and visual mode (selected line range).

| Key | Action |
|-----|--------|
| `<leader>go` | Permalink: pinned to the file's last commit SHA (404 if unpushed) |
| `<leader>gO` | Link on upstream default branch (master/main); moves as branch changes |

With multiple remotes (e.g. `newscred` + fork) a picker asks which one.
Line numbers come from the buffer, so uncommitted edits can shift them.

## Claude Code (claudecode.nvim)

On nvim start the plugin runs a WebSocket server and writes a lockfile to
`~/.claude/ide/<port>.lock`. A `claude` running in another tmux pane connects
to this instance and gets live awareness of the current file, cursor line, and
visual selection — the VSCode integration, in Neovim.

Connect: run `claude` in a separate tmux pane, type `/ide` inside it, and pick
this nvim instance (its workspace path is shown to disambiguate).

| Key | Action |
|-----|--------|
| `<leader>as` | (visual) Send selection to Claude as an @-mention |

Selection/file tracking works only in **real file buffers**. Inside a diffview
that means the **working-tree side**; the committed/HEAD side is a synthetic
`diffview://` buffer and cannot be sent or @-mentioned. To pull committed lines
into Claude, jump to the real file with `gf` first, then select there.

## Completion (blink.cmp, super-tab)

| Key | Action |
|-----|--------|
| `<Tab>` | Accept selected / expand snippet / jump forward |
| `<S-Tab>` | Snippet jump backward |
| `<C-n>` / `<Down>` | Next item |
| `<C-p>` / `<Up>` | Previous item |
| `<C-space>` | Show completions / toggle docs |
| `<C-e>` | Cancel completion |
| `<C-b>` / `<C-f>` | Scroll docs up / down |
| `<C-k>` | Toggle signature help |

## Splits / Windows

| Key | Action |
|-----|--------|
| `<C-w>s` | Split horizontally (stacked) |
| `<C-w>v` | Split vertically (side by side) |
| `:sp [file]` | Horizontal split, optionally open file |
| `:vs [file]` | Vertical split, optionally open file |
| `<C-w>q` | Close current split |
| `<C-w>o` | Close all other splits |
| `<C-w>=` | Equalize split sizes |

Open into a split: telescope result `<C-x>` horizontal / `<C-v>` vertical;
neo-tree `S` horizontal / `s` vertical.

## Window / Pane Navigation (tmux-aware)

| Key | Action |
|-----|--------|
| `<C-h>` | Move left (window or tmux pane) |
| `<C-j>` | Move down |
| `<C-k>` | Move up |
| `<C-l>` | Move right |
| `<C-\>` | Previous pane |

## Scrolling (neoscroll, smooth)

| Key | Action |
|-----|--------|
| `<C-u>` / `<C-d>` | Half page up / down |
| `<C-b>` / `<C-f>` | Full page up / down |
| `<C-y>` / `<C-e>` | Line up / down |
| `zt` / `zz` / `zb` | Cursor line to top / center / bottom |

## Sticky Scroll (treesitter-context)

Enclosing function/class/method stays pinned to the top of the window
while scrolling (like VSCode sticky scroll). On by default.

| Command | Action |
|---------|--------|
| `:TSContext toggle` | Toggle sticky scroll on/off |

## Indent Guides (indent-blankline)

Muted vertical guides on every indent level. On by default.

| Command | Action |
|---------|--------|
| `:IBLToggle` | Toggle indent guides on/off |
