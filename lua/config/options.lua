-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.scrolloff = 10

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
-- Enable with: NVIM_ASCII_ICONS=1 nvim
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
