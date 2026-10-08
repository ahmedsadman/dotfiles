# Neovim dependencies

External tools this Neovim config needs beyond the config files themselves.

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

| Dependency      | Why                                              | Check                     | macOS (brew)              | Debian/Ubuntu (apt)          |
| --------------- | ------------------------------------------------ | ------------------------- | ------------------------- | ---------------------------- |
| neovim          | The editor                                       | `command -v nvim`         | `brew install neovim`     | `apt install neovim`         |
| git             | lazy.nvim / Mason clone plugins & servers        | `command -v git`          | `brew install git`        | `apt install git`            |
| C compiler + make | Builds telescope-fzf-native and treesitter parsers | `command -v cc && command -v make` | Xcode CLT: `xcode-select --install` | `apt install build-essential` |
| ripgrep         | Telescope live grep (`rg`)                       | `command -v rg`           | `brew install ripgrep`    | `apt install ripgrep`        |
| fd              | Faster Telescope file finding                    | `command -v fd`           | `brew install fd`         | `apt install fd-find`        |
| node + npm      | Mason runtime for the `pyright` and `ts_ls` LSPs | `command -v node && command -v npm` | `brew install node`       | `apt install nodejs npm`     |
| go              | Mason runtime for the `gopls` LSP                 | `command -v go`           | `brew install go`         | `apt install golang-go`      |
| dart            | Provides the `dartls` LSP (not in Mason)         | `command -v dart`         | `brew tap dart-lang/dart && brew install dart` | Add Google's apt repo ([dart.dev/get-dart](https://dart.dev/get-dart)), then `apt install dart` |
| Claude Code CLI | claudecode.nvim IDE integration (file/selection tracking) | `command -v claude` | `npm install -g @anthropic-ai/claude-code` | `npm install -g @anthropic-ai/claude-code` |

### Debian/Ubuntu caveats

- `apt` neovim is often too old for this config (lazy.nvim needs a recent
  version). Prefer the [unstable PPA](https://launchpad.net/~neovim-ppa/+archive/ubuntu/unstable)
  or the official appimage if plugins fail to load.
- `fd-find` installs the binary as `fdfind`, not `fd`. Symlink it:
  `ln -s "$(command -v fdfind)" ~/.local/bin/fd`.

## Post-install

1. Open `nvim` once — [lazy.nvim](https://github.com/folke/lazy.nvim)
   bootstraps and installs all plugins.
2. Mason then auto-installs the LSP servers (`lua_ls`, `pyright`, `ts_ls`,
   `gopls`). Check with `:Mason` and `:checkhealth`.

## Nerd Font (manual)

Icons in neo-tree, lualine, and render-markdown need a
[Nerd Font](https://www.nerdfonts.com/). This is a terminal setting, not a
Neovim one — install a Nerd Font and select it in your terminal profile.
