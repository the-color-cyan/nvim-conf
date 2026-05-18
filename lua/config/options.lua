-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.scrolloff = 10

-- Remote/SSH responsiveness profile.
-- Enable explicitly with `NVIM_SSH_FAST=1 nvim`. Keeps redraws cheap on high-latency
-- terminals such as PowerShell -> SSH -> wezterm.
if vim.env.NVIM_SSH_FAST == "1" then
	vim.opt.lazyredraw = true
	vim.opt.cursorline = false
	vim.opt.cursorcolumn = false
	vim.opt.relativenumber = false
	vim.opt.number = true
	vim.opt.signcolumn = "yes:1"
	vim.opt.updatetime = 500
	vim.opt.timeoutlen = 300
	vim.opt.ttimeoutlen = 10
	vim.opt.synmaxcol = 240
	vim.opt.redrawtime = 500
	vim.opt.laststatus = 2
	vim.opt.showtabline = 1
	vim.diagnostic.config({
		virtual_text = false,
		virtual_lines = false,
		update_in_insert = false,
	})
end

-- markdown-preview
vim.g.mkdp_port = 6969

-- blink-cmp allow supermaven completions on newline, tab, and space
vim.g.ai_cmp = false

-- show inline diagnostic text
vim.diagnostic.config({
	virtual_text = true,
	signs = true,
	underline = true,
	update_in_insert = false,
})

-- termius compatibility
vim.opt.guicursor = ""

-- ASCII icon compatibility for environments without a Nerd Font.
-- Toggle off with: NVIM_ASCII_ICONS=0 nvim
-- LazyVim's defaults use Nerd Font glyphs in diagnostics, git signs, completion
-- kinds, statusline components, etc. Keep the labels short and plain so they
-- render correctly in restricted terminals.
if vim.g.ascii_icons then
	LazyVim.config.icons = vim.tbl_deep_extend("force", LazyVim.config.icons, {
	misc = {
		dots = "...",
	},
	dap = {
		Stopped = { "> ", "DiagnosticWarn", "DapStoppedLine" },
		Breakpoint = "B ",
		BreakpointCondition = "C ",
		BreakpointRejected = { "R ", "DiagnosticError" },
		LogPoint = "L ",
	},
	diagnostics = {
		Error = "E ",
		Warn = "W ",
		Hint = "H ",
		Info = "I ",
	},
	git = {
		added = "+ ",
		modified = "~ ",
		removed = "- ",
	},
	kinds = {
		Array = "Array ",
		Boolean = "Bool ",
		Class = "Class ",
		Codeium = "Codeium ",
		Color = "Color ",
		Control = "Control ",
		Collapsed = "> ",
		Constant = "Const ",
		Constructor = "Ctor ",
		Copilot = "Copilot ",
		Enum = "Enum ",
		EnumMember = "EnumM ",
		Event = "Event ",
		Field = "Field ",
		File = "File ",
		Folder = "Dir ",
		Function = "Func ",
		Interface = "Iface ",
		Key = "Key ",
		Keyword = "Keywd ",
		Method = "Method ",
		Module = "Mod ",
		Namespace = "NS ",
		Null = "Null ",
		Number = "Num ",
		Object = "Obj ",
		Operator = "Op ",
		Package = "Pkg ",
		Property = "Prop ",
		Reference = "Ref ",
		Snippet = "Snip ",
		String = "Str ",
		Struct = "Struct ",
		Supermaven = "SM ",
		TabNine = "Tab9 ",
		Text = "Text ",
		TypeParameter = "Type ",
		Unit = "Unit ",
		Value = "Value ",
		Variable = "Var ",
	},
})
end
