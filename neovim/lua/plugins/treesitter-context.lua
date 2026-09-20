return {
  "nvim-treesitter/nvim-treesitter-context",
  event = { "BufReadPost", "BufNewFile" },
  opts = {
    max_lines = 3,
    -- anchor context to the line at the top of the window, like VSCode sticky scroll
    mode = "topline",
  },
}
