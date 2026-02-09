require("nvim-treesitter.configs").setup({
	ensure_installed = {"javascript", "python","css","html", "c", "lua", "c_sharp", "vim", "vimdoc", "query", "markdown", "markdown_inline", "go"},

	sync_install = false,

	auto_install = true,

	highlight = {
		enable = true,
		disable = { "rust" },
		additional_vim_regex_highlighting = false,
	},
})
