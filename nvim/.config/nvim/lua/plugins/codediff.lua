return {
	{
		"esmuellert/codediff.nvim",
		cmd = "CodeDiff",
		opts = {
			diff = {
				compact = true,
				compact_context_lines = 8,
				compact_sync_folds = true,
			},
		},
		keys = {
			{ "<leader>dr", "<cmd>CodeDiff HEAD<cr>", desc = "CodeDiff: Review all tracked changes since HEAD" },
			{ "<leader>dv", "<cmd>CodeDiff<cr>", desc = "CodeDiff: Toggle Diff View" },
			{ "<leader>dh", "<cmd>CodeDiff history %<cr>", desc = "CodeDiff: File History" },
			{ "<leader>dH", "<cmd>CodeDiff history<cr>", desc = "CodeDiff: Repository History" },
			{ "<leader>gV", "<cmd>CodeDiff --staged<cr>", desc = "CodeDiff: Review Staged Changes" },
		},
	},
}
