return {
	{
		"nvim-neo-tree/neo-tree.nvim",
		branch = "v3.x",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-tree/nvim-web-devicons", -- иконки файлов
			"MunifTanjim/nui.nvim",
		},
		config = function()
			require("neo-tree").setup({
				close_if_last_window = true, -- автоматически закрывать Neo-tree
				popup_border_style = "rounded",
				enable_git_status = true,
				enable_diagnostics = true,
				default_component_configs = {
					icon = {
						folder_closed = "",
						folder_open = "",
						folder_empty = "ﰊ",
					},
				},
				window = {
					width = 35,
					mappings = {
						["<cr>"] = "open",
					},
				},
				filesystem = {
					filtered_items = {
						visible = true, -- показывать скрытые файлы
						hide_dotfiles = false, -- тоже показывает .gitignore и т.д.
						hide_by_name = {},
					},
				},
			})

			vim.keymap.set("n", "<leader>e", ":Neotree toggle<CR>", { desc = "Toggle Neo-tree" })
			vim.keymap.set("n", "<leader>f", ":Neotree float<CR>", { desc = "Floating Neo-tree" })
			vim.keymap.set("n", "<leader>o", ":Neotree reveal<CR>", { desc = "Reveal current file in Neo-tree" })
		end,
	},
}
