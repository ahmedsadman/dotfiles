return {
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      local gitsigns = require("gitsigns")
      gitsigns.setup({
        current_line_blame = true,
        current_line_blame_opts = { delay = 300, virt_text_pos = "eol" },
        current_line_blame_formatter = "<author>, <author_time:%Y-%m-%d> - <summary>",
        on_attach = function(bufnr)
          local function map(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
          end

          -- in diff mode ]c/[c are native jumps; fall back to gitsigns otherwise
          map("n", "]c", function()
            if vim.wo.diff then
              vim.cmd.normal({ "]c", bang = true })
            else
              gitsigns.nav_hunk("next")
            end
          end, "Next hunk")
          map("n", "[c", function()
            if vim.wo.diff then
              vim.cmd.normal({ "[c", bang = true })
            else
              gitsigns.nav_hunk("prev")
            end
          end, "Prev hunk")

          map("n", "<leader>gb", function()
            gitsigns.blame_line({ full = true })
          end, "Blame line (full popup)")
          map("n", "<leader>gB", gitsigns.toggle_current_line_blame, "Toggle line blame")
          map("n", "<leader>gp", gitsigns.preview_hunk, "Preview hunk")
        end,
      })
    end,
  },
}
