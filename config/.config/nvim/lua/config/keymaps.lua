-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Leave insert mode with jk
vim.keymap.set("i", "jk", "<Esc>", { desc = "Exit insert mode" })

-- Shift+j/k jumps 5 lines (replaces join lines and keyword lookup)
vim.keymap.set({ "n", "x" }, "J", "5j", { desc = "Jump 5 lines down" })
vim.keymap.set({ "n", "x" }, "K", "5k", { desc = "Jump 5 lines up" })

-- Shift+x deletes the buffer and keeps the window, next to H/L buffer switching (replaces delete char before cursor)
vim.keymap.set("n", "X", function()
  Snacks.bufdelete()
end, { desc = "Delete Buffer" })

-- Option+click opens the link under the mouse
vim.keymap.set("n", "<A-LeftMouse>", "<LeftMouse>gx", { remap = true, desc = "Open link under mouse" })
