return {
  "lukas-reineke/indent-blankline.nvim",
  main = "ibl",
  event = { "BufReadPost", "BufNewFile" },
  opts = {
    -- thinnest vertical bar glyph (default ▎ is a chunkier three-eighths block)
    indent = { char = "▏" },
    scope = { enabled = false },
  },
}
