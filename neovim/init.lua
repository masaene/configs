local vim = vim
local opt = vim.opt
--local Plug = vim.fn['plug#']

opt.number = true
opt.relativenumber = true
opt.tabstop = 4
opt.autoindent = true
opt.shiftwidth = 4
opt.hlsearch = true
opt.incsearch = true
opt.wildmenu = true
opt.inccommand = ''
opt.wrap = false
opt.autoread = true
opt.autochdir = true
opt.completeopt = {"menu", "popup"}

vim.keymap.set('n', '<SPACE>h', '<C-w>h')
vim.keymap.set('n', '<SPACE>l', '<C-w>l')
vim.keymap.set('n', '<SPACE>j', '<C-w>j')
vim.keymap.set('n', '<SPACE>k', '<C-w>k')
vim.keymap.set('n', '*', '*N')

vim.lsp.config('pyright', {
  cmd = { "pyright-langserver", "--stdio" },
  filetypes = { "python" },
  root_markers = { ".git"},
  settings = {
    python = {
      analysis = {
        extraPaths = {
          "/mnt/c/Program Files/Webots/lib/controller/python"
        },
        useLibraryCodeForTypes = true
      }
    }
  }
})

vim.lsp.config('rust-analyzer', {
  cmd = { "rust-analyzer" },
  filetypes = { "rust" },
  root_markers = { ".git"},
})

vim.lsp.enable('pyright')
vim.lsp.enable('rust-analyzer')

vim.diagnostic.config({
	virtual_text = true,
	signs = true,
})

vim.cmd('colorscheme unokai')
