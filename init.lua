vim.cmd("set expandtab")
vim.cmd("set tabstop=2")
vim.cmd("set softtabstop=2")
vim.cmd("set shiftwidth=2")
vim.cmd("set autoindent")
vim.cmd("set number")


vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*",
  command = [[%s/\s\+$//e]],
})

-- Reset search
vim.keymap.set('n', '<leader>h', ':nohlsearch<CR>')
-- Map tab to move between windows
vim.keymap.set('n', '<Tab>', "<C-w><C-w>")
-- Map escape to exit terminal mode
vim.keymap.set('t', '<Esc>', "<C-\\><C-n><C-w>h",{silent = true})


require("config.lazy")


require("lazy").setup("plugins")

vim.lsp.enable('lua_ls')
vim.lsp.enable('metals')
vim.lsp.enable('clangd')
