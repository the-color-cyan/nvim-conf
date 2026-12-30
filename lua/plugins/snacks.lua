---custom logo type beat
local function icon(ascii, glyph)
	return vim.g.ascii_icons and ascii or glyph
end

return {
	"snacks.nvim",
	opts = {
		dashboard = {
			preset = {
				pick = function(cmd, opts)
					return LazyVim.pick(cmd, opts)()
				end,
				header = [[
 _____  ___    _______    ______  ___      ___  __     ___      ___ 
(\"   \|"  \  /"     "|  /    " \|"  \    /"  ||" \   |"  \    /"  |
|.\\   \    |(: ______) // ____  \\   \  //  / ||  |   \   \  //   |
|: \.   \\  | \/    |  /  /    ) :)\\  \/. ./  |:  |   /\\  \/.    |
|.  \    \. | // ___)_(: (____/ //  \.    //   |.  |  |: \.        |
|    \    \ |(:      "|\        /    \\   /    /\  |\ |.  \    /:  |
 \___|\____\) \_______) \"_____/      \__/    (__\_|_)|___|\__/|___|
                                                                    
]],
         -- stylua: ignore
         ---@type snacks.dashboard.Item[]
         keys = {
           { icon = icon("F ", " "), key = "f", desc = "find file", action = ":lua Snacks.dashboard.pick('files')" },
           { icon = icon("N ", " "), key = "n", desc = "new file", action = ":ene | startinsert" },
           { icon = icon("G ", " "), key = "g", desc = "find text", action = ":lua Snacks.dashboard.pick('live_grep')" },
           { icon = icon("R ", " "), key = "r", desc = "recent files", action = ":lua Snacks.dashboard.pick('oldfiles')" },
           { icon = icon("C ", " "), key = "c", desc = "config", action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})" },
           { icon = icon("S ", " "), key = "s", desc = "restore session", section = "session" },
           { icon = icon("X ", " "), key = "x", desc = "lazy extras", action = ":LazyExtras" },
           { icon = icon("L ", "󰒲 "), key = "l", desc = "lazy", action = ":Lazy" },
           { icon = icon("Q ", " "), key = "q", desc = "quit", action = ":qa" },
         },
			},
			sections = {
				{ section = "header" },
				{
					pane = 2,
					section = "terminal",
					enabled = function()
						return vim.fn.executable("colorscript") == 1
					end,
					cmd = "colorscript -e square",
					height = 5,
					padding = 5,
				},
				{ section = "keys", gap = 0, padding = 1 },
				{
					pane = 2,
					icon = icon("R ", " "),
					title = "Recent Files",
					section = "recent_files",
					indent = 2,
					padding = 1,
				},
				{
					pane = 2,
					icon = icon("P ", " "),
					title = "Projects",
					section = "projects",
					indent = 2,
					padding = 1,
				},
				{
					pane = 2,
					icon = icon("G ", " "),
					title = "Git Status",
					section = "terminal",
					enabled = function()
						return Snacks.git.get_root() ~= nil
					end,
					cmd = "git status --short --branch --renames",
					height = 5,
					padding = 1,
					ttl = 5 * 60,
					indent = 3,
				},
				{ section = "startup" },
			},
		},

		zen = {
			show = {
				statusline = false,
				tabline = false,
			},
			win = {
				width = 120,
			},
		},
		styles = {
			zen = {
				backdrop = {
					transparent = true,
					blend = 20,
				},
			},
		},
	},
}

--  ███▄    █ ▓█████  ▒█████   ██▒   █▓ ██▓ ███▄ ▄███▓
--  ██ ▀█   █ ▓█   ▀ ▒██▒  ██▒▓██░   █▒▓██▒▓██▒▀█▀ ██▒
-- ▓██  ▀█ ██▒▒███   ▒██░  ██▒ ▓██  █▒░▒██▒▓██    ▓██░
-- ▓██▒  ▐▌██▒▒▓█  ▄ ▒██   ██░  ▒██ █░░░██░▒██    ▒██
-- ▒██░   ▓██░░▒████▒░ ████▓▒░   ▒▀█░  ░██░▒██▒   ░██▒
-- ░ ▒░   ▒ ▒ ░░ ▒░ ░░ ▒░▒░▒░    ░ ▐░  ░▓  ░ ▒░   ░  ░
-- ░ ░░   ░ ▒░ ░ ░  ░  ░ ▒ ▒░    ░ ░░   ▒ ░░  ░      ░
--    ░   ░ ░    ░   ░ ░ ░ ▒       ░░   ▒ ░░      ░
--          ░    ░  ░    ░ ░        ░   ░         ░
--                                 ░
