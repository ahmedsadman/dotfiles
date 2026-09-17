return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons",
    },
    lazy = false,
    config = function()
      require("neo-tree").setup({
        filesystem = {
          filtered_items = {
            hide_dotfiles = false,
            hide_gitignored = false,
          },
          follow_current_file = { enabled = true },
          use_libuv_file_watcher = true,
        },
      })
      vim.keymap.set("n", "<leader>e", "<Cmd>Neotree toggle<CR>", { desc = "Neo-tree toggle" })
      vim.keymap.set("n", "<leader>o", "<Cmd>Neotree focus<CR>", { desc = "Neo-tree focus" })

      -- auto-quit when neo-tree is the last remaining window
      vim.api.nvim_create_autocmd("BufEnter", {
        nested = true,
        callback = function()
          if #vim.api.nvim_list_wins() == 1 and vim.bo.filetype == "neo-tree" then
            vim.cmd("quit")
          end
        end,
      })
    end,
  },
}
