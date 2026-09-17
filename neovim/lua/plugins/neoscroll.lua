return {
  "karb94/neoscroll.nvim",
  opts = {
    easing = "sine",
    -- allow WinScrolled during animation so nvim-scrollbar tracks the scroll live
    ignored_events = { "CursorMoved" },
  },
}
