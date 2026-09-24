vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.signcolumn = "yes"

-- Decouple vim registers from the system clipboard so deletes/yanks don't
-- clobber external clipboard content; <leader>y / <leader>p hit the clipboard
-- explicitly (see keymaps.lua).
vim.opt.clipboard = ""

-- Re-equalize window splits when the outer nvim size changes, e.g. after
-- closing a tmux pane so this pane widens. Neovim otherwise only scales
-- windows proportionally on resize, leaving a side-by-side diff lopsided.
-- diffview's file panel is winfixwidth, so it keeps its width while the two
-- diff windows redistribute to fill the new space.
vim.api.nvim_create_autocmd("VimResized", {
  group = vim.api.nvim_create_augroup("resize_equalize", { clear = true }),
  pattern = "*",
  command = "wincmd =",
})
