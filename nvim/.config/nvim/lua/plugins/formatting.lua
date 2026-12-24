-- Resolve the native dependency beside the selected package, including pnpm junctions.
local function native_biome(node_modules)
	local package_dir = vim.uv.fs_realpath(node_modules .. "/@biomejs/biome")
	if not package_dir then
		return
	end
	local arch = vim.uv.os_uname().machine:lower():find("arm") and "arm64" or "x64"
	local binary = "/cli-win32-" .. arch .. "/biome.exe"
	return vim.uv.fs_realpath(vim.fs.dirname(package_dir) .. binary)
		or vim.uv.fs_realpath(package_dir .. "/node_modules/@biomejs" .. binary)
end

return {
	{ "mason-org/mason.nvim", opts = { ensure_installed = { "biome", "deno" } } },
	{
		"stevearc/conform.nvim",
		opts = function(_, opts)
			-- Avoid launching cmd.exe and Node on every save. Keep project-local Biome first.
			if vim.fn.has("win32") == 1 then
				local packages = vim.fn.stdpath("data") .. "/mason/packages/"
				local biome = native_biome(packages .. "biome/node_modules") or "biome"
				local local_biome = require("conform.util").from_node_modules("biome")
				local deno = packages .. "deno/deno.exe"
				opts.default_format_opts.timeout_ms = 6000 -- allow a cold start on Windows
				opts.formatters = opts.formatters or {}
				opts.formatters.biome = {
					command = function(self, ctx)
						local shim = local_biome(self, ctx)
						if shim == "biome" then
							return biome
						end
						return native_biome(vim.fs.dirname(vim.fs.dirname(shim))) or shim
					end,
				}
				if vim.fn.executable(deno) == 1 then
					opts.formatters.deno_fmt = { command = deno }
				end
			end

			local by_ft = opts.formatters_by_ft
			-- Override LazyVim's Markdown defaults while retaining lint fixes and TOC updates.
			by_ft.markdown = { "deno_fmt", "markdownlint-cli2", "markdown-toc" }
			by_ft["markdown.mdx"] = { "markdownlint-cli2", "markdown-toc" }
			for _, ft in ipairs({ "yaml", "html", "less", "scss", "vue" }) do
				by_ft[ft] = { "deno_fmt" }
			end
			for _, ft in ipairs({
				"javascript", "javascriptreact", "typescript", "typescriptreact",
				"json", "jsonc", "css", "graphql",
			}) do
				by_ft[ft] = { "biome" }
			end
		end,
	},
}
