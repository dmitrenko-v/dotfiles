local util = require 'lspconfig.util'

vim.api.nvim_create_autocmd("LspAttach", {
	desc = "LSP actions",
	callback = function(event)
		local opts = { buffer = event.buf }

		vim.keymap.set("n", "K", "<cmd>lua vim.lsp.buf.hover()<cr>", opts)
		vim.keymap.set("n", "gd", "<cmd>lua vim.lsp.buf.definition()<cr>", opts)
		vim.keymap.set("n", "gD", "<cmd>lua vim.lsp.buf.declaration()<cr>", opts)
		vim.keymap.set("n", "gi", "<cmd>lua vim.lsp.buf.implementation()<cr>", opts)
		vim.keymap.set("n", "go", "<cmd>lua vim.lsp.buf.type_definition()<cr>", opts)
		vim.keymap.set("n", "gr", "<cmd>lua vim.lsp.buf.references()<cr>", opts)
		vim.keymap.set("n", "<leader>ca", "<cmd>lua vim.lsp.buf.code_action()<cr>", opts)
		vim.keymap.set("n", "gs", "<cmd>lua vim.lsp.buf.signature_help()<cr>", opts)
		vim.keymap.set("n", "<leader>rr", "<cmd>lua vim.lsp.buf.rename()<cr>", opts)
	end,
})

vim.lsp.config("ts_ls", {})
vim.lsp.config("clangd", {})
vim.lsp.config("roslyn", {})
vim.lsp.config("pyright", {})
vim.lsp.config("angularls", {})
vim.lsp.config("gopls", {})
vim.lsp.config("tailwindcss-language-server", { 
	cmd = {"tailwindcss-language-server", "--stdio"},
	filetypes = {"html", "htmlangular"},
	workspace_required = true,
	root_dir = function(bufnr, on_dir)
		local root_files = {
		  -- Generic
		  'tailwind.config.js',
		  'tailwind.config.cjs',
		  'tailwind.config.mjs',
		  'tailwind.config.ts',
		  'postcss.config.js',
		  'postcss.config.cjs',
		  'postcss.config.mjs',
		  'postcss.config.ts',
		  '.postcssrc.json',
		  '.git',
		}
		local fname = vim.api.nvim_buf_get_name(bufnr)
		root_files = util.insert_package_json(root_files, 'tailwindcss', fname)
		root_files = util.root_markers_with_field(root_files, { 'mix.lock', 'Gemfile.lock' }, 'tailwind', fname)
		on_dir(vim.fs.dirname(vim.fs.find(root_files, { path = fname, upward = true })[1]))
    end,
	settings = {
    tailwindCSS = {
      validate = true,
      lint = {
        cssConflict = 'warning',
        invalidApply = 'error',
        invalidScreen = 'error',
        invalidVariant = 'error',
        invalidConfigPath = 'error',
        invalidTailwindDirective = 'error',
        recommendedVariantOrder = 'warning',
      },
      classAttributes = {
        'class',
        'className',
        'class:list',
        'classList',
        'ngClass',
      },
      includeLanguages = {
        htmlangular = 'html',
      },
    },
  },
  before_init = function(_, config)
	if not config.settings then
	  config.settings = {}
	end
	if not config.settings.editor then
	  config.settings.editor = {}
	end
	if not config.settings.editor.tabSize then
	  config.settings.editor.tabSize = vim.lsp.util.get_effective_tabstop()
	end
  end,
})

vim.lsp.enable("clangd")
vim.lsp.enable("ts_ls")
vim.lsp.enable("pyright")
vim.lsp.enable("angularls")
vim.lsp.enable("tailwindcss-language-server")
vim.lsp.enable("gopls")
