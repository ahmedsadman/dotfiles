return {
  -- auto-detect per-file indentation (tabstop/shiftwidth/expandtab) from the
  -- buffer content or a repo .editorconfig, like VSCode's "Detect Indentation"
  "tpope/vim-sleuth",
  event = { "BufReadPre", "BufNewFile" },
}
