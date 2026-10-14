return {
  {
    "folke/snacks.nvim",
    -- function keys (not ":lua ...<CR>") so a visual selection is still active
    -- when gitbrowse runs and the URL gets the full #Lstart-Lend range.
    keys = {
      {
        "<leader>go",
        function()
          require("snacks").gitbrowse({ what = "permalink" })
        end,
        mode = { "n", "v" },
        desc = "Open GitHub permalink (commit SHA)",
      },
      {
        "<leader>gO",
        function()
          require("snacks").gitbrowse({ what = "file", branch = require("config.git").default_branch() })
        end,
        mode = { "n", "v" },
        desc = "Open GitHub link on default branch",
      },
    },
  },
}
