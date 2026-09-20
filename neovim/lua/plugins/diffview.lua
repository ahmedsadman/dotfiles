return {
  {
    "sindrets/diffview.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    config = function()
      local actions = require("diffview.actions")

      -- resolve the upstream base ref to diff a branch/PR against.
      -- remote priority newscred > upstream > origin matches the CMP workflow
      -- (org remote is "newscred", not origin); branch falls back master -> main.
      local function base_ref()
        local remotes = vim.fn.systemlist({ "git", "remote" })
        local remote = vim.tbl_contains(remotes, "newscred") and "newscred"
          or vim.tbl_contains(remotes, "upstream") and "upstream"
          or "origin"

        local head = vim.fn.systemlist({ "git", "symbolic-ref", "--short", "refs/remotes/" .. remote .. "/HEAD" })[1]
        if vim.v.shell_error == 0 and head and head ~= "" then
          return head
        end
        for _, b in ipairs({ "master", "main" }) do
          vim.fn.system({ "git", "rev-parse", "--verify", remote .. "/" .. b })
          if vim.v.shell_error == 0 then
            return remote .. "/" .. b
          end
        end
        return remote .. "/master"
      end

      -- file_history caches the git log, so it goes stale after new/amended
      -- commits. reopen against the current HEAD to reload the commit list.
      local function reload_branch_commits()
        vim.cmd("DiffviewClose")
        vim.cmd("DiffviewFileHistory --range=" .. base_ref() .. "..HEAD")
      end

      require("diffview").setup({
        enhanced_diff_hl = true,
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
