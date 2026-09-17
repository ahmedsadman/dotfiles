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
