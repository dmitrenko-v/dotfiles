require("conform").setup({
  formatters_by_ft = {
    javascript = { "prettier" },
	typescript = { "prettier" },
	python = { "black" },
	htmlangular = { "prettier" },
	html = { "prettier" },
    javascriptreact = { "prettier" },
    typescriptreact = { "prettier" },
	cs = { "csharpier" },
	c = {"clang-format"},
	go = { "gofmt" }
  },

  formatters = {
	prettier = {
		prepend_args = {"--tab-width=4", "--print-width=120"}
	},
	csharpier = { command = "/home/vdmtr/.dotnet/tools/csharpier", args = {"format"}, stdin=true },
  }
})

vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*",
  callback = function(args)
    require("conform").format({ bufnr = args.buf })
  end,
})


