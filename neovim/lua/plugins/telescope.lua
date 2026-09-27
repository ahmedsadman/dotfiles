return {
  {
    "nvim-telescope/telescope.nvim",
    version = "*",
    dependencies = {
      "nvim-lua/plenary.nvim",
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    },
    config = function()
      -- Heavy/generated dirs always skipped, even though we search hidden + gitignored files
      local ignore_dirs = { ".git", "node_modules", ".venv", "venv", "__pycache__" }

      local find_command = { "fd", "--type", "f", "--hidden", "--no-ignore" }
      for _, dir in ipairs(ignore_dirs) do
        vim.list_extend(find_command, { "--exclude", dir })
      end

      local vimgrep_arguments = {
        "rg", "--color=never", "--no-heading", "--with-filename",
        "--line-number", "--column", "--smart-case", "--hidden", "--no-ignore", "--trim",
      }
      for _, dir in ipairs(ignore_dirs) do
        vim.list_extend(vimgrep_arguments, { "--glob", "!" .. dir })
      end

      require("telescope").setup({
        defaults = {
          vimgrep_arguments = vimgrep_arguments,
        },
        pickers = {
          find_files = { find_command = find_command },
        },
      })
      require("telescope").load_extension("fzf")
      local builtin = require("telescope.builtin")
      vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Telescope find files" })
      vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Telescope live grep" })
      vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Telescope buffers" })
      vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Telescope help tags" })
      vim.keymap.set("n", "<leader>/", builtin.current_buffer_fuzzy_find, { desc = "Telescope search in buffer" })
    end,
  },
}
