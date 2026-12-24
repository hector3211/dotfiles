return {
	{
		"neovim/nvim-lspconfig",
		opts = {
			inlay_hints = { enabled = false },
			servers = {
				-- gopls = {}, -- needs Go installed; see lazy.lua
				oxlint = {
					flags = { debounce_text_changes = 250 },
					-- Use default rules even in projects without an Oxlint config.
					root_dir = function(bufnr, on_dir)
						on_dir(vim.fs.root(bufnr, {
							{ ".oxlintrc.json", ".oxlintrc.jsonc", "oxlint.config.ts" },
							{ "package.json", ".git" },
						}) or vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr)))
					end,
				},
				-- Biome runs through Conform, not a second lint server.
				biome = { enabled = false },
				denols = { enabled = false }, -- Deno is only used for formatting.
				cssls = {},
				tailwindcss = {},
				-- Limit background sync while typing; requests still flush pending edits.
				tsc = { flags = { debounce_text_changes = 250 } },
				html = {},
				yamlls = {
					settings = {
						yaml = {
							keyOrdering = false,
							customTags = {
								"!Ref scalar",
								"!Sub scalar",
								"!GetAtt scalar",
								"!Join sequence",
								"!Select sequence",
								"!Split sequence",
								"!If sequence",
								"!Equals sequence",
								"!And sequence",
								"!Or sequence",
								"!Not sequence",
								"!FindInMap sequence",
								"!ImportValue scalar",
								"!Condition scalar",
							},
						},
					},
				},
				lua_ls = {
					settings = {
						Lua = {
							diagnostics = {
								disable = { "incomplete-signature-doc", "trailing-space" },
								unusedLocalExclude = { "_*" },
							},
							format = { enable = false },
						},
					},
				},
			},
		},
	},
}
