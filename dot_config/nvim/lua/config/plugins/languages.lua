return {
	{
		"williamboman/mason.nvim",
		opts = {},
	},
	{
		"nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
		build = ":TSUpdate",
		config = function()
			local treesitter = require("nvim-treesitter")
			treesitter.setup()
			treesitter.install({
				"lua", "luadoc", "luap", "luau", "java", "javascript", "typescript", "tsx",
				"css", "html", "markdown", "markdown_inline", "python", "vimdoc", "vim",
				"c", "cmake", "svelte",
			})
			vim.api.nvim_create_autocmd("FileType", {
				callback = function(ev)
					local lang = vim.treesitter.language.get_lang(ev.match) or ev.match
					if pcall(vim.treesitter.start, ev.buf, lang) then
						vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
					end
				end,
			})
		end,
	},
	{
		"stevearc/conform.nvim",
		event = { "BufWritePre" },
		cmd = { "ConformInfo" },
		keys = {
			{
				"<leader>fm",
				function()
					require("conform").format({ async = true, lsp_format = "fallback" })
				end,
				mode = { "n", "v" },
				desc = "Format code",
			},
		},
		opts = {
			formatters_by_ft = {
				lua = { "stylua" },
				javascript = { "prettierd" },
				typescript = { "prettierd" },
				javascriptreact = { "prettierd" },
				typescriptreact = { "prettierd" },
				svelte = { "prettierd" },
				astro = { "prettierd" },
				css = { "prettierd" },
				html = { "prettierd" },
				json = { "prettierd" },
				markdown = { "prettierd" },
				python = { "black" },
				java = { "google-java-format" },
				c = { "clang-format" },
				cpp = { "clang-format" },
				go = { "gofumpt" },
			},
		},
	},
}
