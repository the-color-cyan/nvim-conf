return {
	"cursortab/cursortab.nvim",
	lazy = false,
	build = "cd server && go build",
	opts = {
		provider = {
			type = "mercuryapi",
			api_key_env = "MERCURY_AI_TOKEN",
		},
		keymaps = {
			-- Keep CursorTab out of insert mode so it does not interfere with normal tab completion.
			accept = false,
			partial_accept = false,
			trigger = false,
		},
		ui = {
			completions = {
				-- Avoid CursorTab's dimmed floating overlay path, which has special cursorline handling.
				addition_style = "highlight",
			},
		},
		behavior = {
			-- On-demand only: completions appear when manually triggered.
			text_change_debounce = -1,
			idle_completion_delay = -1,
			enabled_modes = {},
			ignore_filetypes = { "", "terminal", "bigfile", "snacks_input", "snacks_notif" },
		},
	},
	config = function(_, opts)
		require("cursortab").setup(opts)

		local function trigger_cursortab_completion()
			local daemon = require("cursortab.daemon")

			-- In insert mode, defer until Neovim has finished processing the key event.
			-- Triggering synchronously can make CursorTab read a stale cursor position.
			if vim.api.nvim_get_mode().mode:sub(1, 1) == "i" then
				vim.schedule(function()
					daemon.send_event_immediate("trigger_completion")
				end)
				return
			end

			daemon.send_event_immediate("trigger_completion")
		end

		vim.keymap.set({ "n", "i" }, "<C-CR>", trigger_cursortab_completion, {
			desc = "Trigger CursorTab completion",
			noremap = true,
			silent = true,
		})
		vim.keymap.set({ "n", "i" }, "<C-Enter>", trigger_cursortab_completion, {
			desc = "Trigger CursorTab completion",
			noremap = true,
			silent = true,
		})
		vim.keymap.set({ "n", "i" }, "\27[13;5u", trigger_cursortab_completion, {
			desc = "Trigger CursorTab completion",
			noremap = true,
			silent = true,
		})

		vim.keymap.set("n", "<Tab>", function()
			if not require("cursortab").accept() then
				return "<Tab>"
			end
			return ""
		end, { desc = "Accept CursorTab completion", expr = true, noremap = true, silent = true })
	end,
}
