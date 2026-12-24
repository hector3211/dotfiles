vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.expandtab = true
vim.opt.wrap = false
vim.opt.scrolloff = 10
vim.opt.colorcolumn = "80"
-- TypeScript 7's Go-native LSP (formerly tsgo).
vim.g.lazyvim_ts_lsp = "tsc"
vim.opt.updatetime = 200

-- Pin the shell on Windows. Launching from Git Bash sets shell=bash with
-- cmd.exe flags (/s /c), which breaks every system() call.
-- LazyVim.terminal.setup("powershell") needs pwsh 7, so use cmd.exe.
if vim.fn.has("win32") == 1 then
	vim.o.shell = "cmd.exe"
	vim.o.shellcmdflag = "/s /c"
	vim.o.shellquote = ""
	vim.o.shellxquote = '"'
	vim.o.shellpipe = ">%s 2>&1"
	vim.o.shellredir = ">%s 2>&1"
end
