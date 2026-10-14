return {
  {
    "sindrets/diffview.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    config = function()
      local actions = require("diffview.actions")

      local base_ref = require("config.git").base_ref

      -- file_history caches the git log, so it goes stale after new/amended
      -- commits. reopen against the current HEAD to reload the commit list.
      local function reload_branch_commits()
        vim.cmd("DiffviewClose")
        vim.cmd("DiffviewFileHistory --range=" .. base_ref() .. "..HEAD")
      end

      require("diffview").setup({
        enhanced_diff_hl = true,
        hooks = {
          -- GitHub-style split diff: a modified line is red on the old side and
          -- green on the new side (stronger tint on the changed chars), instead
          -- of vim's blue DiffChange/DiffText on both sides.
          diff_buf_win_enter = function(_, _, ctx)
            if not ctx.layout_name:match("^diff2") then
              return
            end
            if ctx.symbol == "a" then
              vim.opt_local.winhl = table.concat({
                "DiffAdd:DiffviewDiffAddAsDelete",
                "DiffDelete:DiffviewDiffDeleteDim",
                "DiffChange:DiffDelete",
                "DiffText:DiffDeleteText",
                "DiffTextAdd:DiffDeleteText",
              }, ",")
            elseif ctx.symbol == "b" then
              vim.opt_local.winhl = table.concat({
                "DiffDelete:DiffviewDiffDeleteDim",
                "DiffChange:DiffAdd",
                "DiffText:DiffAddText",
                "DiffTextAdd:DiffAddText",
              }, ",")
            end
          end,
        },
        view = {
          default = { layout = "diff2_horizontal" },
          merge_tool = { layout = "diff3_horizontal" },
        },
        keymaps = {
          file_panel = {
            { "n", "<cr>", actions.focus_entry, { desc = "Open diff and focus it" } },
            { "n", "<leader>o", actions.focus_files, { desc = "Focus file panel" } },
          },
          file_history_panel = {
            { "n", "<cr>", actions.focus_entry, { desc = "Open diff and focus it" } },
            { "n", "<leader>o", actions.focus_files, { desc = "Focus history panel" } },
            { "n", "R", reload_branch_commits, { desc = "Reload branch commits from HEAD" } },
          },
          view = {
            { "n", "<leader>o", actions.focus_files, { desc = "Focus file panel" } },
          },
        },
      })

      vim.keymap.set("n", "<leader>gd", "<Cmd>DiffviewOpen<CR>", { desc = "Diffview open (working changes)" })
      vim.keymap.set("n", "<leader>gm", function()
        vim.cmd("DiffviewOpen " .. base_ref() .. "...HEAD")
      end, { desc = "Diffview branch vs upstream base" })
      -- gm shows the branch's net diff collapsed; gM lists each commit so you
      -- can expand a commit to its files and view per-commit diffs.
      vim.keymap.set("n", "<leader>gM", function()
        vim.cmd("DiffviewFileHistory --range=" .. base_ref() .. "..HEAD")
      end, { desc = "Diffview branch commits (log + per-commit diff)" })
      vim.keymap.set("n", "<leader>gc", "<Cmd>DiffviewClose<CR>", { desc = "Diffview close" })
      vim.keymap.set("n", "<leader>gh", "<Cmd>DiffviewFileHistory %<CR>", { desc = "Diffview file history (current file)" })
      vim.keymap.set("n", "<leader>gH", "<Cmd>DiffviewFileHistory<CR>", { desc = "Diffview repo history" })
    end,
  },
}
