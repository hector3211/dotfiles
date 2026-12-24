return {
	{
		"folke/snacks.nvim",
		opts = {
			explorer = { enabled = false },
			bigfile = { enabled = true, size = 1024 * 1024, line_length = 750 },
			scroll = { enabled = false },
		},
	},
	{
		"saghen/blink.cmp",
		opts = { completion = { list = { max_items = 80 } } },
	},
	{
		"stevearc/oil.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		-- Directory arguments need Oil before Neovim reads the first buffer.
		lazy = not vim.iter(vim.fn.argv()):any(function(path)
			return vim.fn.isdirectory(path) == 1 or path:match("^oil.*://") ~= nil
		end),
		event = "VeryLazy",
		cmd = "Oil",
		opts = {
			default_file_explorer = true,
			keymaps = {
				["<S-h>"] = "actions.toggle_hidden",
				["\\"] = "actions.close",
			},
		},
		keys = {
			{
				"<leader>e",
				function()
					require("oil").toggle_float()
				end,
				desc = "Toggle Oil",
			},
			{
				"<leader>E",
				function()
					require("oil").open_float(vim.uv.cwd())
				end,
				desc = "Oil (cwd)",
			},
			{
				"<leader>fe",
				function()
					require("oil").open_float(LazyVim.root())
				end,
				desc = "Oil (root dir)",
			},
			{
				"<leader>fE",
				function()
					require("oil").open_float(vim.uv.cwd())
				end,
				desc = "Oil (cwd)",
			},
		},
	},
}
