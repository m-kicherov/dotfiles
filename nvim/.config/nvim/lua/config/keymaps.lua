-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
local keymap = vim.keymap
local opts = { noremap = true, silent = true }

-- Normal mode and command mode
keymap.set("n", ";", ":")
keymap.set("i", "jj", "<ESC>")
--Delete a word backwards
keymap.set("n", "<C-a>", "gg<S-v>G")

--Select all
keymap.set("n", "<C-a>", "gg<S-v>G")

--Tabs
keymap.set("n", "te", "tabedit", opts)
keymap.set("n", "<tab>", ":tabnext<Return>", opts)
keymap.set("n", "<s-tab>", ":tabprev<Return>", opts)

--Split
keymap.set("n", "ss", ":split<Return>", opts)
keymap.set("n", "sv", ":vsplit<Return>", opts)
keymap.set("n", "<leader>h", ":vertical resize +5<CR>", opts) -- расширить влево
keymap.set("n", "<leader>l", ":vertical resize -5<CR>", opts) -- сузить вправо
keymap.set("n", "<leader>k", ":resize +5<CR>", opts) -- увеличить вверх
keymap.set("n", "<leader>j", ":resize -5<CR>", opts) -- уменьшить вниз

keymap.set("n", "<C-b>", ":BlameToggle", opts)

-- motion
vim.keymap.set("n", "H", "^") -- H = начало (непробельное)
vim.keymap.set("n", "L", "$") -- L = конец строки

--procarastenate
keymap.set("n", "<leader>fml", ":CellularAutomaton make_it_rain<CR>")

--qiuck fix
vim.api.nvim_set_keymap("n", "<leader>qj", ":cnext<CR>", { noremap = true, silent = true })
vim.api.nvim_set_keymap("n", "<leader>qk", ":cprev<CR>", { noremap = true, silent = true })
