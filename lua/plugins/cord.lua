return {
	"vyfor/cord.nvim",
	enabled = vim.env.SSH_CONNECTION == nil and vim.env.NVIM_SSH_FAST ~= "1",
	build = ":Cord update",
	opts = {
		editor = {
			client = "neovim",
			tooltip = "i'm vimbing",
			icon = nil,
		},
		display = {
			theme = "default",
			flavor = "accent",
			swap_fields = false,
			swap_icons = false,
		},
	},
}
