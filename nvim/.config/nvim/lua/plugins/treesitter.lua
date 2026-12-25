return { -- Parser
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	lazy = false,
	build = ":TSUpdate",
	config = function()
		require("nvim-treesitter").install({ "lua", "c", "cpp", "python",
			"javascript", "typescript", "tsx", "html", "css" })

		vim.api.nvim_create_autocmd("FileType", {
			pattern = { "lua", "c", "cpp", "python", "javascript", "typescript",
				"javascriptreact", "typescriptreact", "html", "css" },
			callback = function()
				pcall(vim.treesitter.start) -- pcall: parser may still be installing on first run
				vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
			end,
		})
	end
}
