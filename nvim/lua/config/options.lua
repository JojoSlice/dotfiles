-- Add Linuxbrew to PATH if it exists (for LSP servers)
local linuxbrew_bin = "/home/linuxbrew/.linuxbrew/bin"
if vim.fn.isdirectory(linuxbrew_bin) == 1 then
	vim.env.PATH = linuxbrew_bin .. ":" .. vim.env.PATH
end

vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.o.number = true
vim.o.relativenumber = true
vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.scrolloff = 20
vim.o.expandtab = true
vim.o.smartindent = true
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.hlsearch = true
vim.o.clipboard = "unnamedplus"
vim.o.signcolumn = "yes"
vim.o.updatetime = 300
vim.o.wrap = true
vim.o.linebreak = true
vim.o.breakindent = true
vim.o.showbreak = "↪ "

-- Defined here (before lazy) so it also applies to the file opened at startup
vim.api.nvim_create_autocmd("FileType", {
	desc = "2-space indent for web filetypes (matches Prettier)",
	group = vim.api.nvim_create_augroup("web-indent", { clear = true }),
	pattern = {
		"javascript", "javascriptreact", "typescript", "typescriptreact",
		"json", "jsonc", "css", "scss", "html", "htmlangular", "yaml", "markdown",
	},
	callback = function(args)
		vim.bo[args.buf].shiftwidth = 2
		vim.bo[args.buf].tabstop = 2
		vim.bo[args.buf].softtabstop = 2
	end,
})

vim.diagnostic.config({
	virtual_text = true,
	signs = true,
	update_in_insert = false,
	underline = true,
	severity_sort = true,
	float = {
		border = "rounded",
		source = true,
	},
})
