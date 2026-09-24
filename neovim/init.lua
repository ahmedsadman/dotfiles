-- leader must be set before lazy.nvim loads so plugin mappings register correctly
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

require("config.options")
require("config.keymaps")
require("config.lazy")
