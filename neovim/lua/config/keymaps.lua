-- Clipboard is decoupled from vim registers (clipboard = "" in options.lua).
-- Plain y/d/p stay in vim's registers, so deletes never clobber the system
-- clipboard; <leader> variants explicitly hit the system clipboard (+).
vim.keymap.set({ "n", "v" }, "<leader>y", '"+y', { desc = "Yank to system clipboard" })
vim.keymap.set("n", "<leader>Y", '"+Y', { desc = "Yank line to system clipboard" })
vim.keymap.set({ "n", "v" }, "<leader>p", '"+p', { desc = "Paste from system clipboard" })
vim.keymap.set({ "n", "v" }, "<leader>P", '"+P', { desc = "Paste before from system clipboard" })

-- Paste over a visual selection without overwriting the register with the
-- replaced text, so the yanked/clipboard content survives repeated pastes.
vim.keymap.set("x", "p", '"_dP', { desc = "Paste over selection, keep register" })

vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, { desc = "Show diagnostic" })

vim.keymap.set("i", "jj", "<Esc>", { desc = "Exit insert mode" })

-- move line/selection up/down like VSCode Alt+Up/Down; == / gv=gv re-indent after the move
vim.keymap.set("n", "<A-j>", ":m .+1<CR>==", { desc = "Move line down" })
vim.keymap.set("n", "<A-k>", ":m .-2<CR>==", { desc = "Move line up" })
vim.keymap.set("v", "<A-j>", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
vim.keymap.set("v", "<A-k>", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- one key to toggle all folds open/closed (foldlevel 0 = all closed)
vim.keymap.set("n", "<leader>z", function()
  if vim.wo.foldlevel > 0 then
    vim.cmd("normal! zM")
  else
    vim.cmd("normal! zR")
  end
end, { desc = "Toggle all folds" })
