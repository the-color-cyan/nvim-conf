return {
	"GustavEikaas/easy-dotnet.nvim",
	enabled = vim.fn.executable("dotnet") == 1 and vim.env.NVIM_SSH_FAST ~= "1",
	ft = { "cs", "fsharp", "fs", "fsx" },
	cmd = { "Dotnet" },
	dependencies = { "nvim-lua/plenary.nvim", "nvim-telescope/telescope.nvim" },
	config = function()
		require("easy-dotnet").setup()
	end,
}
