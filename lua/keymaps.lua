vim.g.mapleader = " "

vim.api.nvim_set_keymap("n", "<leader>w", ":w<CR>", { noremap = true, silent = true })
vim.api.nvim_set_keymap("n", "<leader>q", ":q<CR>", { noremap = true, silent = true })
vim.api.nvim_set_keymap("n", "<leader>wq", ":wq<CR>", { noremap = true, silent = true })

vim.api.nvim_set_keymap("n", "<leader>r", ":!go run .<CR>", { noremap = true, silent = true })
vim.api.nvim_set_keymap("n", "<leader>g", ":!go run %<CR>", { noremap = true, silent = true })
vim.api.nvim_set_keymap("n", "<leader>ri", ":!go mod init a<CR>", { noremap = true, silent = true })

vim.api.nvim_set_keymap("n", "<leader>dc", ":!docker-compose up -d<CR>", { noremap = true, silent = true })
