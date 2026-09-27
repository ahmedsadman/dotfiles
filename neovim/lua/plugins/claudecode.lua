return {
  {
    "coder/claudecode.nvim",
    dependencies = { "folke/snacks.nvim" },
    -- Load on startup, not on-command: with auto_start the WebSocket server
    -- must already be up so a `claude` in a separate tmux pane can discover
    -- this instance via its ~/.claude/ide/<port>.lock file.
    event = "VeryLazy",
    keys = {
      -- Only sendable from a REAL file buffer. Inside a diffview that is the
      -- working-tree side; the committed/HEAD side is a synthetic
      -- `diffview://` buffer and cannot be sent.
      { "<leader>as", "<cmd>ClaudeCodeSend<cr>", mode = "v", desc = "Send selection to Claude" },
    },
    config = function()
      require("claudecode").setup({
        auto_start = true,
        -- claude runs in its own tmux pane, so no embedded terminal is spawned.
        terminal = { provider = "none" },
      })
    end,
  },
}
