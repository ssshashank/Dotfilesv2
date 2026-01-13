return {
	{
		"williamboman/mason.nvim",
		lazy = false,
		config = function()
			require("mason").setup()
		end,
	},
	-- mason_lsp_config.lua

	{
		"neovim/nvim-lspconfig",
		lazy = false,
		config = function()
			-- capabilities from cmp-nvim-lsp
			local capabilities = require("cmp_nvim_lsp").default_capabilities()

			-- small helper so we don't repeat ourselves
			local function setup(server, extra)
				local cfg = vim.tbl_deep_extend("force", {
					capabilities = capabilities,
				}, extra or {})

				-- 1) extend/define config
				vim.lsp.config(server, cfg)
				-- 2) enable it (auto-starts on matching filetypes)
				vim.lsp.enable(server)
			end

			-- Lua
			setup("lua_ls")

			-- swift
			setup("swift")
			setup("sourcekit")

			-- Ruby
			setup("solargraph")

			-- CSS
			setup("cssls")

			-- JSON
			setup("jsonls")

			-- Tailwind
			setup("tailwindcss")

			-- HTML
			setup("html")

			-- TypeScript / JS
			setup("ts_ls", {
				handlers = {
					["textDocument/publishDiagnostics"] = vim.lsp.with(vim.lsp.diagnostic.on_publish_diagnostics, {
						virtual_text = false,
						signs = false,
						underline = true,
						update_in_insert = false,
					}),
				},
			})

			-- Rust
			setup("rust_analyzer", {
				filetypes = { "rust" },
				settings = {
					["rust-analyzer"] = {
						cargo = {
							allFeatures = true,
						},
					},
				},
			})

			-- Go
			setup("gopls", {
				filetypes = { "go", "gomod" },
				cmd = { "gopls" },
				settings = {
					gopls = {
						completeUnimported = true,
						usePlaceholders = true,
						analyses = {
							unusedparams = true,
							nilness = true,
							shadow = true,
							buildtag = true,
							printf = true,
							unreachable = true,
							unsafeptr = true,
						},
						staticcheck = true,
						gofumpt = true,
					},
				},
			})

			-- SQL
			setup("sqls", {
				filetypes = { "sql" },
				cmd = { "sqls" },
			})

			-- Keymaps
			vim.keymap.set("n", "K", vim.lsp.buf.hover, {})
			vim.keymap.set("n", "gd", vim.lsp.buf.definition, {})
			vim.keymap.set("n", "<leader>gr", vim.lsp.buf.references, {})
			vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, {})

			-- Highlight groups (diagnostics / floats)
			vim.api.nvim_set_hl(0, "LspDiagnosticsDefaultError", { fg = "#FF6C6B", bg = "#121212" })
			vim.api.nvim_set_hl(0, "LspDiagnosticsDefaultWarning", { fg = "#ECBE7B", bg = "#121212" })
			vim.api.nvim_set_hl(0, "LspDiagnosticsDefaultInformation", { fg = "#51AFEF", bg = "#121212" })
			vim.api.nvim_set_hl(0, "LspDiagnosticsDefaultHint", { fg = "#98BE65", bg = "#121212" })

			vim.api.nvim_set_hl(0, "NormalFloat", { bg = "#121212" })
			-- vim.api.nvim_set_hl(0, "FloatBorder", { fg = "#51AFEF", bg = "#141617" })
		end,
	},
}
