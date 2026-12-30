local function is_win()
	return vim.fn.has("win32") == 1
end

return {
	"neovim/nvim-lspconfig",
	opts = {
		servers = {
			nil_ls = {
				mason = false,
				enabled = not is_win(),
				cmd = { "nil" },
			},
			gopls = {
				mason = false,
				cmd = { "/run/current-system/sw/bin/gopls" },
			},
		},
	},
}
