return {
  "nvim-treesitter/nvim-treesitter-context",
  event = { "BufReadPost", "BufNewFile" },
  opts = {
    max_lines = 5,
    -- collapse each context node to its first line so nested parents (class + method) both fit
    multiline_threshold = 1,
    -- anchor context to the line at the top of the window, like VSCode sticky scroll
    mode = "topline",
  },
}
