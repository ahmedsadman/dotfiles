return {
  "petertriho/nvim-scrollbar",
  event = { "BufReadPost", "BufNewFile" },
  dependencies = { "lewis6991/gitsigns.nvim" },
  config = function()
    require("scrollbar").setup({
      handle = { color = "#45475a" },
      marks = {
        Error = { color = "#f38ba8" },
        Warn = { color = "#fab387" },
        Info = { color = "#89dceb" },
        Hint = { color = "#94e2d5" },
        GitAdd = { text = "┃", color = "#a6e3a1" },
        GitChange = { text = "┃", color = "#f9e2af" },
        GitDelete = { color = "#f38ba8" },
      },
      excluded_filetypes = { "neo-tree", "DiffviewFiles" },
    })
    require("scrollbar.handlers.gitsigns").setup()
    require("scrollbar.handlers.diagnostic").setup()
  end,
}
