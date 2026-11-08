return {
	{
		"neovim/nvim-lspconfig",
		dependencies = { "saghen/blink.cmp" },
		config = function()
			vim.lsp.config("*", {
				capabilities = require("blink.cmp").get_lsp_capabilities(),
			})

			local ts_lang_settings = {
				format = { enable = false },
				updateImportsOnFileMove = { enabled = "always" },
				inlayHints = {
					parameterNames = { enabled = "literals" },
					parameterTypes = { enabled = true },
					variableTypes = { enabled = false },
					propertyDeclarationTypes = { enabled = true },
					functionLikeReturnTypes = { enabled = true },
					enumMemberValues = { enabled = true },
				},
			}
			vim.lsp.config("vtsls", {
				settings = {
					typescript = ts_lang_settings,
					javascript = ts_lang_settings,
					vtsls = {
						autoUseWorkspaceTsdk = true,
						enableMoveToFileCodeAction = true,
					},
				},
			})

			-- TypeScript-specific keymaps (vtsls)
			vim.api.nvim_create_autocmd("LspAttach", {
				group = vim.api.nvim_create_augroup("vtsls-keymaps", { clear = true }),
				callback = function(args)
					local client = vim.lsp.get_client_by_id(args.data.client_id)
					if not client or client.name ~= "vtsls" then
						return
					end
					local function action(kind)
						return function()
							vim.lsp.buf.code_action({ apply = true, context = { only = { kind }, diagnostics = {} } })
						end
					end
					local function map(lhs, rhs, desc)
						vim.keymap.set("n", lhs, rhs, { buffer = args.buf, desc = desc })
					end
					map("<leader>co", action("source.organizeImports"), "Organize imports")
					map("<leader>cM", action("source.addMissingImports.ts"), "Add missing imports")
					map("<leader>cu", action("source.removeUnused.ts"), "Remove unused")
					map("<leader>cF", action("source.fixAll.ts"), "Fix all (TS)")
					map("gS", function()
						local params = vim.lsp.util.make_position_params(0, client.offset_encoding)
						client:exec_cmd({
							title = "Go to source definition",
							command = "typescript.goToSourceDefinition",
							arguments = { params.textDocument.uri, params.position },
						}, { bufnr = args.buf }, function(err, result)
							if err or not result or vim.tbl_isempty(result) then
								vim.notify("No source definition found", vim.log.levels.INFO)
								return
							end
							vim.lsp.util.show_document(result[1], client.offset_encoding, { focus = true })
						end)
					end, "Go to source definition")
				end,
			})

			vim.api.nvim_create_autocmd("BufWritePre", {
				group = vim.api.nvim_create_augroup("eslint-fix-all", { clear = true }),
				pattern = { "*.ts", "*.tsx", "*.js", "*.jsx" },
				callback = function(args)
					if #vim.lsp.get_clients({ bufnr = args.buf, name = "eslint" }) > 0 then
						vim.cmd("LspEslintFixAll")
					end
				end,
			})

			vim.lsp.config("lua_ls", {
				settings = {
					Lua = {
						runtime = { version = "LuaJIT" },
						telemetry = { enable = false },
					},
				},
			})
			vim.lsp.config("yamlls", {
				settings = {
					yaml = {
						schemaStore = {
							enable = true,
							url = "https://www.schemastore.org/api/json/catalog.json",
						},
						schemas = {
							["https://json.schemastore.org/github-workflow.json"] = "/.github/workflows/*",
							["https://json.schemastore.org/github-action.json"] = "action.{yml,yaml}",
						},
						format = { enable = true },
						validate = true,
						completion = true,
						hover = true,
					},
				},
			})
			vim.lsp.config("pyright", {
				settings = {
					python = {
						analysis = {
							typeCheckingMode = "basic",
							autoSearchPaths = true,
							useLibraryCodeForTypes = true,
							diagnosticMode = "workspace",
						},
					},
				},
			})

			vim.lsp.enable({
				"vtsls", "lua_ls", "html", "cssls", "jsonls", "eslint",
				"yamlls", "pyright", "gopls", "tailwindcss", "angularls",
			})
		end,
	},

	{
		"folke/lazydev.nvim",
		ft = "lua",
		opts = {
			library = {
				{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
			},
		},
	},

	{
		"williamboman/mason.nvim",
		opts = {
			registries = {
				"github:mason-org/mason-registry",
				"github:Crashdummyy/mason-registry",
			},
		},
	},

	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		dependencies = { "williamboman/mason.nvim" },
		opts = {
			ensure_installed = {
				"stylua",
				"prettierd",
				"csharpier",
				"vtsls",
				"tailwindcss-language-server",
				"lua-language-server",
				"html-lsp",
				"css-lsp",
				"eslint-lsp",
				"json-lsp",
				"roslyn",
				"yaml-language-server",
				"actionlint",
				"pyright",
				"ruff",
				"gopls",
				"goimports",
				"angular-language-server",
			},
		},
	},

	{
		"seblyng/roslyn.nvim",
		ft = "cs",
		dependencies = { "saghen/blink.cmp" },
		opts = function()
			return {
				capabilities = require("blink.cmp").get_lsp_capabilities(),
			}
		end,
	},

	{
		"stevearc/conform.nvim",
		opts = {
			formatters_by_ft = {
				lua = { "stylua" },
				javascript = { "prettierd" },
				javascriptreact = { "prettierd" },
				typescript = { "prettierd" },
				typescriptreact = { "prettierd" },
				html = { "prettierd" },
				css = { "prettierd" },
				json = { "prettierd" },
				cs = { "csharpier" },
				yaml = { "prettierd" },
				dart = { "dart_format" },
				python = { "ruff_format", "ruff_organize_imports" },
				go = { "goimports" },
				htmlangular = { "prettierd" },
			},
			format_on_save = {
				timeout_ms = 1500,
				lsp_format = "fallback",
			},
		},
	},
}
