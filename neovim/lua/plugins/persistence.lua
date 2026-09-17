return {
  {
    "folke/persistence.nvim",
    lazy = false,
    opts = {},
    config = function(_, opts)
      -- Drop "blank"/"terminal" so empty and terminal windows aren't persisted.
      vim.o.sessionoptions = "buffers,curdir,folds,tabpages,winsize,winpos,help,globals,skiprtp"

      require("persistence").setup(opts)

      -- Plugin views with special buffers (neo-tree, diffview) don't survive a
      -- session restore - they come back as blank panes, and neo-tree errors
      -- with E95. Close them before the session is written so they aren't saved.
      vim.api.nvim_create_autocmd("User", {
        pattern = "PersistenceSavePre",
        callback = function()
          pcall(vim.cmd, "DiffviewClose")
          pcall(vim.cmd, "Neotree close")
        end,
      })

      -- Auto-restore the session for the cwd when nvim starts with no file
      -- args (bare `nvim`, which is how tmux-resurrect relaunches it).
      -- Opening a specific file or a git commit editor (argc > 0) is skipped.
      vim.api.nvim_create_autocmd("VimEnter", {
        group = vim.api.nvim_create_augroup("persistence_autoload", { clear = true }),
        nested = true,
        callback = function()
          if vim.fn.argc() == 0 then
            require("persistence").load()
          end
        end,
      })

      vim.keymap.set("n", "<leader>qs", function()
        require("persistence").load()
      end, { desc = "Restore session (cwd)" })
      vim.keymap.set("n", "<leader>ql", function()
        require("persistence").load({ last = true })
      end, { desc = "Restore last session" })
      vim.keymap.set("n", "<leader>qd", function()
        require("persistence").stop()
      end, { desc = "Stop session save" })
    end,
  },
}
