vim.keymap.set({"n", "v"}, "<leader>y", "\"+y")
vim.keymap.set("n", "p", "\"0p")
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv") 
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")
vim.api.nvim_create_autocmd('TextYankPost', {
	group = vim.api.nvim_create_augroup('highlight_yank', { clear = true }),
	desc = 'Hightlight selection on yank',
	callback = function()
		vim.highlight.on_yank() 
	end,
})
