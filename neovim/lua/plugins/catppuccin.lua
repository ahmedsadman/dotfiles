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
          local darken = require("catppuccin.utils.colors").darken
          return {
            LineNr = { fg = colors.overlay0 },
            CursorLineNr = { fg = colors.lavender },
            -- stronger tints for the changed chars inside a modified line;
            -- diffview maps DiffText onto these per side (see diffview.lua)
            DiffAddText = { bg = darken(colors.green, 0.40, colors.base) },
            DiffDeleteText = { bg = darken(colors.red, 0.40, colors.base) },
          }
        end,
      })
      vim.cmd.colorscheme("catppuccin")
    end,
  },
}
