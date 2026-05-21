-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Keep this config checkout up to date when Neovim starts.
-- Runs in the background and only notifies when something changed or failed.
vim.schedule(function()
	local config_dir = vim.fn.stdpath("config")
	vim.system({ "git", "-C", config_dir, "pull", "--ff-only", "--autostash" }, { text = true }, function(result)
		vim.schedule(function()
			local output = vim.trim((result.stdout or "") .. "\n" .. (result.stderr or ""))
			if result.code ~= 0 then
				vim.notify("Failed to update Neovim config:\n" .. output, vim.log.levels.WARN)
			elseif output ~= "" and not output:find("Already up to date", 1, true) and not output:find("Already up%-to%-date", 1) then
				vim.notify("Updated Neovim config from remote. Restart Neovim to use any config changes.", vim.log.levels.INFO)
			end
		end)
	end)
end)

-- Markdown diagnostics tend to be noisy (especially prose/style linting).
-- Keep LSP/features available, but suppress all diagnostics for markdown buffers.
local function disable_markdown_diagnostics(buf)
	local filetype = vim.bo[buf].filetype
	if filetype == "markdown" or filetype == "markdown.mdx" then
		vim.diagnostic.enable(false, { bufnr = buf })
	end
end

vim.api.nvim_create_autocmd({ "FileType", "BufEnter", "LspAttach" }, {
	callback = function(args)
		disable_markdown_diagnostics(args.buf)
	end,
})

-- overwrite tab spacing for F# files
vim.api.nvim_create_autocmd("FileType", {
	pattern = "fsharp",
	callback = function(args)
		vim.bo[args.buf].tabstop = 4
		vim.bo[args.buf].shiftwidth = 4
	end,
})

local f = require("config.functions")
Rustfmt_Cache = {}
-- rust file tabstop and shiftwidth formatting passed in by rustfmt
vim.api.nvim_create_autocmd("FileType", {
	pattern = "rust",
	callback = function(args)
		local tab_spaces = f.get_rustfmt_config(args.file)

		vim.bo[args.buf].tabstop = tab_spaces
		vim.bo[args.buf].shiftwidth = tab_spaces
	end,
})
