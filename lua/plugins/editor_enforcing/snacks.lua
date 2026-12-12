-- ~/.config/nvim/lua/plugins/editor_enforcing/snacks.lua

local function fit_dashboard_header(text, target_width)
	local lines = vim.split(text, "\n", { plain = true })
	local fitted = {}

	for _, line in ipairs(lines) do
		line = line:gsub("^⠀+", ""):gsub("⠀+$", "")
		local width = vim.fn.strchars(line)

		if width > target_width and target_width > 1 then
			local chars = {}
			for i = 0, target_width - 1 do
				local idx = math.floor(i * (width - 1) / (target_width - 1))
				chars[#chars + 1] = vim.fn.strcharpart(line, idx, 1)
			end
			line = table.concat(chars)
		end

		fitted[#fitted + 1] = line
	end

	return table.concat(fitted, "\n")
end

local function focus_or_hide_terminal()
	local current_buf = vim.api.nvim_get_current_buf()
	if vim.bo[current_buf].filetype == "snacks_terminal" then
		for _, terminal in ipairs(Snacks.terminal.list()) do
			if terminal.buf == current_buf then
				terminal:hide()
				return
			end
		end
	end

	Snacks.terminal.focus(nil, { count = vim.v.count1 })
end

return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,

	opts = {
		-- ┳━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┳
		-- ┃ 1. 视觉与 UI 模块 (UI & Visuals)                            ┃
		-- ┻━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┻
		image = {
			enabled = true,
			doc = { enabled = true, inline = false, max_width = 40 },
			formats = {
				"png",
				"jpg",
				"jpeg",
				"gif",
				"bmp",
				"webp",
				"tiff",
				"heic",
				"avif",
				"mp4",
				"mov",
				"avi",
				"mkv",
				"webm",
				"pdf",
			},
		},
		dashboard = {
			enabled = true,
			width = 40,
			pane_gap = 8,
			preset = {
				header = fit_dashboard_header([[
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⠀⠀⠀⠀⠀⠹⣦⠀⢀⣤⣤⣤⣄⠀⠀⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⠀⠀⠀⠀⠀⠀⠈⢳⡘⠷⣦⣄⠀⠀⠀⠉⠙⠛⠂⠦⣤⣀⡀⠀⠀⠀⠀⠀⠀⢀⣀⣀⣤⣤⣤⣤⠄⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢹⡄⠀⠀⠀⠀⠀⠀⠀⠻⣄⠀⠉⠙⠳⠶⢤⣤⣀⣀⣀⠀⠉⠙⠀⠀⣤⡴⠖⠛⠋⠉⠩⡀⠀⣰⠏⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣀⣈⣷⠀⠀⠀⠀⠀⠀⠀⠀⢹⣄⣀⣀⠀⠀⠀⠀⠀⠉⠉⢛⣿⠿⠛⠀⠀⠀⠀⠀⠀⠀⠠⠂⣰⠏⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣠⣤⡶⠾⠛⠛⠉⠉⠉⠱⡄⠀⠀⠀⠀⠀⠀⠀⢫⠉⠉⠛⠛⠶⢦⣤⣀⡴⠋⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣼⠋⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣤⡾⠛⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⢲⣄⠀⠀⠀⠀⠀⠈⡄⠀⠀⠀⠀⠀⡨⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⡾⠃⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣶⠟⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢹⣷⣤⡀⠀⠀⠀⢱⣀⠀⠀⢀⠔⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⡴⠋⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⣴⠟⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡠⠛⠋⠉⠉⠓⠤⣀⠘⡆⠈⢲⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⠾⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⢀⡾⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⠜⠀⠐⠀⠀⠀⠐⠒⠒⠛⠳⠤⢦⣤⡤⠤⠤⢤⣤⣤⡴⠖⠊⠁⠈⢷⣄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⣾⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠠⠀⢀⠊⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠒⠠⣀⠈⠻⡄⠀⠀⠀⠀⠀⠹⣧⡀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⣸⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡐⠁⢠⠂⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠢⢜⣆⠀⠀⠀⠀⠀⠘⢷⡄⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⣿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡐⠀⢀⠃⠀⠀⡀⠀⠀⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠹⠄⠀⠀⠀⠀⠀⠈⣿⡀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⢰⡏⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⠁⠀⡎⠀⠀⠀⠘⢦⡜⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⣷⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⢸⡇⠀⠀⠀⢠⠀⠀⠀⠀⠀⠀⠀⠀⠆⠀⡼⠁⠀⠀⠀⣠⠊⠙⡗⠄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡀⠀⠀⠀⠀⠀⢹⡇⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⢸⡇⠀⠀⠀⣾⠀⠀⠀⠀⠀⠀⠀⢸⠀⢠⠁⠀⠀⡠⠚⠁⠀⠀⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⠈⣿⠀⠀⠀⠀⠀
⠀⠀⠀⢀⣴⠟⠁⠀⠀⠀⣿⠀⠀⠠⢤⣀⠀⢠⡇⠀⡬⠤⣲⣥⣶⣶⣶⣤⡁⢧⠀⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢰⠀⠀⠀⠀⠀⠀⠀⠀⠈⠀⠀⠀⠀⢸⡆⢿⠀⠀⠀⠀⠀
⠀⠀⣠⡿⠁⠀⠀⠀⠀⠀⠻⡄⣀⣴⠶⠾⠿⣿⠃⠀⣸⣿⣿⣋⣹⣿⣿⣿⠻⡞⡀⢡⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⠀⠀⠀⠀⠀⠀⠀⠀⢀⠀⠀⠀⠀⢸⡇⣸⠀⠀⠀⠀⠀
⠀⣰⡟⠀⠀⠀⠀⠀⠀⠀⠀⣸⠟⠡⢤⣄⡀⠘⠀⢰⣿⠏⣼⣿⣿⣿⣿⣿⡇⠀⢡⠈⡆⠀⠀⠀⠀⠀⠀⠀⠀⢸⠀⠀⠀⠀⠀⠀⠀⠀⡘⠀⠀⠀⠀⣾⠀⠿⠀⠀⠀⠀⠀
⢠⡿⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⠀⠀⠀⠀⢹⡄⡄⢿⣏⠀⣿⣿⣿⣿⣿⣿⠀⠀⠀⢣⠸⡄⠀⠀⠀⠀⠀⠀⠀⡏⠀⠀⠀⠀⠀⠀⠀⢠⠃⠀⠀⠀⠐⣋⣴⠀⠀⠀⠀⠀⠀
⢸⣇⠀⠀⠀⠀⠀⠀⠀⠀⠀⢻⣦⠀⠀⠀⠈⠁⠇⠀⠀⠀⠙⠿⣭⣽⠿⠃⠀⠀⠀⠀⠡⡘⣆⠀⠀⠀⠀⠀⢰⠃⠀⠀⠀⠀⠀⠀⣠⡏⠀⠀⢀⣤⣾⣿⡇⠀⠀⠀⠀⠀⠀
⠀⢻⣄⠀⠀⢰⣆⠀⠀⠀⠀⢸⣿⣷⣦⣤⣤⣴⣦⢰⠀⠀⠀⠀⠀⠀⠀⠀⢀⣤⣤⣄⣀⣈⠑⠑⠤⠤⠤⠠⠻⣀⣀⣀⣀⠀⣠⣴⡿⠁⣠⣶⣿⣿⣿⣿⠁⠀⠀⠀⠀⠀⠀
⠀⠀⠙⢷⣄⡘⣿⣦⡀⠀⠀⢸⣿⣽⣿⡇⢀⣴⣿⡜⣦⣄⡀⠀⠀⠀⠀⠀⡾⣽⣿⣿⣿⠏⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⣿⣿⠇⠈⢿⣿⣿⣿⣿⣿⡇⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠈⠙⠛⠈⠛⠶⣤⣸⡿⣿⣽⣿⣿⣿⣿⣿⣿⠟⠻⢶⣦⣄⣀⠀⢿⣿⡽⠟⠁⠀⠀⠀⠀⠀⠀⠀⣀⣤⡾⣿⣾⣿⣋⠁⠀⠀⡌⣿⣿⣿⣿⣿⣷⡀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠻⢷⣿⣟⣿⣿⡿⣻⣿⣿⣿⡛⣿⣿⣷⣶⣶⣶⣤⣤⣴⣶⣶⠶⣿⣛⣿⣟⠛⣩⣋⣿⠉⢷⣀⢀⡇⢹⣿⣿⣿⣿⣿⣿⣦⣄⡀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣤⣶⣿⣋⡙⣿⣿⣿⣿⣿⣿⣿⣎⢣⢤⣼⠀⠀⣿⣷⣟⣢⣿⣷⣿⣿⣿⣿⡏⠉⠉⢹⠀⠀⣉⣿⣴⡆⣿⣿⣿⣿⣿⣿⣿⡿⠛⠁⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⢷⣿⣿⣿⣾⣿⣿⣿⣿⣿⣿⣿⣿⣷⣍⡙⠀⠀⢸⣿⣿⣿⣿⣿⣿⣿⣿⣿⡇⠀⠀⠈⡆⠀⠐⣚⣿⡇⢻⣿⣿⣿⣿⣿⣿⠁⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⣶⠖⢛⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣶⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⡀⠀⠀⠘⡄⠀⣱⡇⠀⣾⣿⣿⣿⣿⣿⠁⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⡴⠛⠉⠈⠙⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⡀⠀⠰⢟⣾⠏⠀⠀⣿⣿⣿⣿⣿⣿⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⣴⠞⠁⠀⠀⠀⠀⠀⢸⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣦⣴⠟⠁⠀⠀⠀⠈⠙⠻⠿⣿⣿⣆⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⣼⠃⠀⠀⠀⠀⣠⠄⠀⠈⠦⡙⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠙⠂⠀⠀⠀
⠀⠀⠀⠀⠀⣰⣏⣒⣂⣉⣉⣁⣀⣀⣀⣀⣀⣈⣓⣮⣟⣻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠈⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
				]], 48),
				keys = {
					{ icon = " ", key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
					{ icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
					{
						icon = " ",
						key = "g",
						desc = "Find Text",
						action = ":lua Snacks.dashboard.pick('live_grep')",
					},
					{
						icon = " ",
						key = "r",
						desc = "Recent Files",
						action = ":lua Snacks.dashboard.pick('oldfiles')",
					},
					{
						icon = " ",
						key = "c",
						desc = "Config",
						action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})",
					},
					{ icon = "󰒲 ", key = "l", desc = "Lazy", action = ":Lazy" },
					{ icon = " ", key = "q", desc = "Quit", action = ":qa" },
				},
			},
			sections = {
				{ section = "header", align = "left" },
				{ pane = 2, section = "keys", gap = 1, padding = 1 },
				{ pane = 2, section = "startup" },
			},
		},
		scroll = { enabled = true, animate = { duration = { step = 15, total = 250 }, easing = "linear" } },
		indent = {
			enabled = true,
			char = "│",
			scope = { enabled = true, char = "│", underline = false, only_current = false },
			chunk = {
				enabled = true,
				char = { corner_top = "╭", corner_bottom = "╰", horizontal = "─", arrow = "─" },
			},
		},
		statuscolumn = {
			enabled = true,
			left = { "mark", "sign" },
			right = { "fold", "git" },
			folds = { open = false, git_hl = false },
		},
		zen = {
			enabled = true,
			toggles = { dim = false, git_signs = false, diagnostics = false },
			show = { statusline = false, tabline = false },
			win = { style = "zen" },
		},
		animate = { enabled = true, duration = 200, easing = "linear", fps = 60 },

		-- ┳━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┳
		-- ┃ 2. 核心效率工具 (Core Utilities)                            ┃
		-- ┻━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┻

		-- 【LazyGit 深度整合】
		lazygit = {
			enabled = true,
			-- 以下是你可以修改的参数
			configure = true, -- 是否自动为 LazyGit 生成配置文件（同步主题色）
			config = {
				os = { editPreset = "nvim-remote" }, -- 设置在 LazyGit 中回车打开文件的方式
				gui = {
					-- 你可以在这里直接写 LazyGit 的原生 yaml 配置
					-- 例如：mouseEvents = false 禁用鼠标
				},
			},
			-- 窗口样式
			win = {
				style = "lazygit", -- 使用内置的悬浮窗样式
			},
		},
		-- 【已修正层级】：这些配置现在正确地位于 opts 内部
		picker = {
			enabled = true,
			ui_select = true,
			layout = { preset = "ivy" },
			formatters = { file = { filename_first = true, truncate = 80 } },
			win = {
				input = {
					keys = {
						["<Esc>"] = { "close", mode = { "n", "i" } },
						["<C-v>"] = { "edit_vsplit", mode = { "i" } },
						["<C-s>"] = { "edit_split", mode = { "i" } },
						["<C-q>"] = { "qflist", mode = { "i" } },
					},
				},
			},
		},

		previewers = {
			git = { native = true },
			file = { max_size = 1024 * 1024, max_line_length = 500 },
		},

		-- 【新增】：启用 Scratch 模块
		scratch = {
			enabled = true,
			name = "SCRATCH",
			ft = "markdown", -- 默认使用 Markdown，方便记事
		},
		-- 底部常驻终端；保留退出后的输出和 Snacks 的多终端堆叠
		terminal = {
			enabled = true,
			auto_close = false,
			win = {
				position = "bottom",
				height = 0.25,
				keys = { term_normal = false }, -- 禁用默认的单 Esc 映射，交给 TUI 使用
				on_buf = function(self)
					local term_opts = { buffer = self.buf, silent = true }
					vim.keymap.set("t", "<Esc><Esc>", [[<C-\><C-n>]], term_opts)
					for _, direction in ipairs({ "h", "j", "k", "l" }) do
						vim.keymap.set("t", "<C-" .. direction .. ">", "<Cmd>wincmd " .. direction .. "<CR>", term_opts)
					end
				end,
			},
		},

		-- ┳━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┳
		-- ┃ 3. 性能优化 (Performance)                                   ┃
		-- ┻━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┻
		bigfile = { enabled = true }, --
		quickfile = { enabled = true }, --
	}, -- ⚠️ opts 在这里闭合，包含以上所有功能开关

	keys = {
		-- UI 快捷键
		{
			"<leader>g",
			function()
				require("snacks").lazygit()
			end,
			desc = "打开 LazyGit",
		},
		{
			"<leader>zz",
			function()
				Snacks.zen()
			end,
			desc = "开启/关闭 Zen 禅模式",
		},
		{
			"<leader>zm",
			function()
				Snacks.zen.zoom()
			end,
			desc = "最大化当前分屏",
		},

		-- Picker 快捷键
		{
			"<leader>ff",
			function()
				Snacks.picker.files()
			end,
			desc = "搜索文件 (Files)",
		},
		{
			"<leader>fg",
			function()
				Snacks.picker.grep()
			end,
			desc = "全局搜索 (Grep)",
		},
		{
			"<leader>fb",
			function()
				Snacks.picker.buffers()
			end,
			desc = "搜索标签页 (Buffers)",
		},
		{
			"<leader>fr",
			function()
				Snacks.picker.recent()
			end,
			desc = "最近文件 (Recent)",
		},
		{
			"<leader>fc",
			function()
				Snacks.picker.files({ cwd = vim.fn.stdpath("config") })
			end,
			desc = "搜索配置 (Config)",
		},
		{
			"<leader>fp",
			function()
				Snacks.picker.projects()
			end,
			desc = "切换项目 (Projects)",
		},

		-- 【新增】：Scratch 快捷键
		-- 空格 + 点：弹出/隐藏草稿本
		{
			"<leader>.",
			function()
				Snacks.scratch()
			end,
			desc = "切换草稿本 (Scratchpad)",
		},
		-- 空格 + 大写 S：打开历史草稿列表
		{
			"<leader>S",
			function()
				Snacks.scratch.select()
			end,
			desc = "查看所有草稿记录",
		},
		-- 主 shell：代码窗口中打开或聚焦，终端中隐藏当前窗口
		{ "<C-/>", focus_or_hide_terminal, mode = { "n", "t" }, desc = "打开/聚焦/隐藏终端" },
		{ "<C-_>", focus_or_hide_terminal, mode = { "n", "t" }, desc = "打开/聚焦/隐藏终端" },
		{
			"<leader>tr",
			function()
				local ft = vim.bo.filetype

				-- 当前支持“单文件编译 -> 同名可执行文件”的语言
				local runnable_single_filetypes = {
					fortran = "Fortran",
					cpp = "C++",
				}

				if not runnable_single_filetypes[ft] then
					vim.notify(
						string.format("当前 filetype=%s 不支持通用单文件运行", ft ~= "" and ft or "(empty)"),
						vim.log.levels.WARN
					)
					return
				end

				local file = vim.fn.expand("%:p")
				local exe_path = vim.fn.expand("%:p:r")
				local cwd = vim.fn.expand("%:p:h")

				if file == "" or vim.fn.filereadable(file) == 0 then
					vim.notify("当前文件不存在，请先保存当前文件", vim.log.levels.WARN)
					return
				end

				if vim.fn.filereadable(exe_path) == 0 then
					vim.notify("未找到当前文件对应的可执行文件，请先构建当前文件", vim.log.levels.WARN)
					return
				end

				-- 如果源文件更新了，但可执行文件还是旧的，先提醒重新构建
				if vim.fn.getftime(file) > vim.fn.getftime(exe_path) then
					vim.notify("源文件比可执行文件新，请先重新构建当前文件", vim.log.levels.WARN)
					return
				end

				-- 独立于主 shell，直接执行文件路径，避免文件名中的空格被 shell 拆分
				Snacks.terminal.open({ exe_path }, { cwd = cwd, count = 2, auto_close = false })
			end,
			desc = "运行当前文件对应的可执行文件",
		},
	},
}
