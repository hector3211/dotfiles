return {
	"esmuellert/codediff.nvim",
	cmd = "CodeDiff",
	keys = {
		{ "<leader>dv", "<cmd>CodeDiff<cr>", desc = "Toggle diff view" },
		{ "<leader>dh", "<cmd>CodeDiff history %<cr>", desc = "Current file history" },
		{ "<leader>dH", "<cmd>CodeDiff history<cr>", desc = "Repository history" },
	},
	opts = {
		diff = {
			compact = true,
			compact_context_lines = 8,
			compact_sync_folds = true,
		},
	},
}
