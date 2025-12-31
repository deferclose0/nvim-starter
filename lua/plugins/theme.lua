return {
	{
		"navarasu/onedark.nvim",
		priority = 1000, -- чтобы тема подгрузилась первой
		config = function()
			require("onedark").setup({
				style = "cool", -- варианты: dark, darker, cool, deep, warm, warmer, light
			})
			require("onedark").load()
		end,
	},
}
