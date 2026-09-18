vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.signcolumn = "yes"

-- yank/delete/paste share the macOS system clipboard (pbcopy/pbpaste)
vim.opt.clipboard = "unnamedplus"

vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, { desc = "Show diagnostic" })

vim.keymap.set("i", "jj", "<Esc>", { desc = "Exit insert mode" })

-- one key to toggle all folds open/closed (foldlevel 0 = all closed)
vim.keymap.set("n", "<leader>z", function()
  if vim.wo.foldlevel > 0 then
    vim.cmd("normal! zM")
  else
    vim.cmd("normal! zR")
  end
end, { desc = "Toggle all folds" })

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
