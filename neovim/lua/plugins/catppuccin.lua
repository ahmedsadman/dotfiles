return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = false,
    priority = 1000,
    config = function()
      require("catppuccin").setup({
        flavour = "macchiato",
        integrations = {
          neotree = true,
          indent_blankline = { enabled = true, colored_indent_levels = false },
        },
        custom_highlights = function(colors)
          return {
            LineNr = { fg = colors.overlay0 },
            CursorLineNr = { fg = colors.lavender },
          }
        end,
      })
      vim.cmd.colorscheme("catppuccin")
    end,
  },
}
