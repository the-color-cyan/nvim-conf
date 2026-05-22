return {
	{
		"stevearc/conform.nvim",
		optional = true,
		opts = {
			formatters = {
				prettier = {
					-- LazyVim's TypeScript extra formats through conform/prettier.
					-- Force 4-space indentation even when Prettier's default would be 2.
					prepend_args = { "--tab-width", "4" },
				},
			},
		},
	},
}
