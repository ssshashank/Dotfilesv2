return {
	"catppuccin/nvim",
	name = "catppuccin",
	priority = 1000,
	config = function()
		require("catppuccin").setup({
			flavour = "mocha",
			background = {
				light = "mocha",
				dark = "mocha",
			},

			-- Helix-style transparent-ish look
			transparent_background = true,

			show_end_of_buffer = false,
			term_colors = false,

			dim_inactive = {
				enabled = true,
				shade = "dark",
				percentage = 0.55,
			},

			no_italic = true,
			no_bold = false,
			no_underline = false,

			-- Sirf style (italic/bold) yaha; colors neeche custom_highlights me
			styles = {
				-- comments = { "italic" },
				-- conditionals = { "italic" },
				loops = {},
				functions = {},
				keywords = {},
				strings = {},
				variables = {},
				numbers = {},
				booleans = {},
				properties = {},
				types = {},
				operators = {},
			},

			-- Background override only – text colors Catppuccin palette se
			color_overrides = {
				mocha = {
					base = "#121212",
					mantle = "#121212",
					crust = "#121212", -- thoda depth chahiye to #141617 bhi rakh sakte ho
				},
			},

			lsp_styles = {
				virtual_text = {
					-- errors = { "italic" },
					-- hints = { "italic" },
					-- warnings = { "italic" },
					-- information = { "italic" },
					-- ok = { "italic" },
				},
				underlines = {
					errors = { "underline" },
					hints = { "underline" },
					warnings = { "underline" },
					information = { "underline" },
					ok = { "underline" },
				},
				inlay_hints = {
					background = true,
				},
			},

			-- Yaha UI + syntax dono ka color define kar rahe hain
			custom_highlights = function(colors)
				return {
					----------------------------------------------------------------
					-- UI / Editor feel (Helix style)
					----------------------------------------------------------------
					CursorLine = { bg = colors.surface0 },
					Visual = { bg = colors.surface1 },

					LineNr = { fg = colors.overlay1, bg = "NONE" },
					CursorLineNr = { fg = colors.text, bg = "NONE", style = { "bold" } },

					Pmenu = { fg = colors.text, bg = colors.mantle },
					PmenuSel = { fg = colors.text, bg = colors.crust, style = { "bold" } },
					PmenuSbar = { bg = colors.mantle },
					PmenuThumb = { bg = colors.overlay1 },

					NormalFloat = { fg = colors.text, bg = colors.base },
					Title = { fg = colors.text, bg = colors.base, style = { "bold" } },
					FloatTitle = { fg = colors.text, bg = colors.base, style = { "bold" } },

					-- Neovim's embedded terminal (used by the dashboard's "Git Status"
					-- pane) can't render a truly transparent/passthrough background —
					-- it always paints a concrete color. Match Ghostty's own background
					-- (see ~/.config/ghostty/config `background`) so the pane blends in
					-- instead of showing as a solid black bar.
					SnacksDashboardNormal = { fg = colors.text, bg = "#141414" },
					SnacksDashboardTerminal = { fg = colors.text, bg = "#141414" },
					SnacksDashboardTitle = { fg = colors.text, bg = "#141414", style = { "bold" } },

					Whitespace = { fg = colors.overlay1, bg = "NONE" },
					NonText = { fg = colors.overlay1, bg = "NONE" },

					IndentBlanklineChar = { fg = colors.overlay1, bg = "NONE" },
					IndentBlanklineContextChar = { fg = colors.overlay1, bg = "NONE" },
					IblIndent = { fg = colors.overlay1 },
					IblScope = { fg = colors.overlay1 },

					TelescopeNormal = { fg = colors.text, bg = colors.mantle },
					-- TelescopeBorder = { fg = "", bg = "NONE" },
					TelescopeTitle = { fg = colors.text, bg = colors.base, style = { "bold" } },
					TelescopePromptNormal = { fg = colors.text, bg = colors.base },
					TelescopePromptBorder = { fg = "", bg = "NONE" },

					----------------------------------------------------------------
					-- Syntax colors – Catppuccin palette se, language-agnostic
					----------------------------------------------------------------
					-- Comments / doc comments
					-- ["@comment"] = { fg = colors.overlay2, style = { "italic" } },

					-- Conditionals / loops
					-- ["@conditional"] = { fg = colors.mauve, style = { "italic" } },
					["@repeat"] = { fg = colors.mauve },

					-- Keywords
					["@keyword"] = { fg = colors.blue },
					-- ["@keyword.function"] = { fg = colors.mauve, style = { "italic" } },
					["@keyword.return"] = { fg = colors.blue },

					-- Functions / methods
					["@function"] = { fg = colors.mauve },
					["@function.call"] = { fg = colors.mauve },
					["@function.builtin"] = { fg = colors.peach },
					["@method"] = { fg = colors.mauve },
					["@method.call"] = { fg = colors.mauve },

					-- Strings
					["@string"] = { fg = colors.green },
					["@string.escape"] = { fg = colors.peach },
					["@string.regex"] = { fg = colors.green },

					-- Variables
					["@variable"] = { fg = colors.text },
					["@variable.builtin"] = { fg = colors.red },
					["@variable.parameter"] = { fg = colors.flamingo },
					["@parameter"] = { fg = colors.flamingo },

					-- Fields / properties
					["@field"] = { fg = colors.teal },
					["@property"] = { fg = colors.teal },

					-- Types
					["@type"] = { fg = colors.yellow },
					["@type.builtin"] = { fg = colors.sky },
					["@type.definition"] = { fg = colors.yellow },
					["@namespace"] = { fg = colors.blue },

					-- Numbers / booleans
					["@number"] = { fg = colors.peach },
					["@float"] = { fg = colors.peach },
					["@boolean"] = { fg = colors.peach },

					-- Operators / punctuation
					["@operator"] = { fg = colors.sky },
					["@punctuation"] = { fg = colors.overlay2 },
					["@punctuation.bracket"] = { fg = colors.overlay2 },
					["@punctuation.delimiter"] = { fg = colors.overlay2 },
				}
			end,

			default_integrations = true,
			integrations = {
				treesitter = true,
				native_lsp = { enabled = true },
				telescope = true,
				cmp = true,
				gitsigns = true,
				which_key = true,
				indent_blankline = { enabled = true },
				noice = true,
				notify = true,
			},
		})

		vim.cmd.colorscheme("catppuccin")
	end,
}
