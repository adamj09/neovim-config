vim.opt.clipboard = 'unnamedplus' -- Using the system's clipboard
vim.opt.completeopt = { 'menu', 'menuone', 'noselect' }
vim.opt.mouse = 'a' -- let's you use the mouse

-- Tabs
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

-- UI
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.splitbelow = true -- New vertical tab splits below
vim.opt.splitright = true -- New horizontal tab splits right
vim.opt.termguicolors = true
vim.opt.showmode = false -- don't show current mode

-- Search
vim.opt.incsearch = true -- don't wait until we hit enter to search (searches as characters are entered)
vim.opt.hlsearch = false -- don't highlight search matches
vim.opt.ignorecase = true -- ignore case by default
vim.opt.smartcase = true -- make case sensitive if upper case used
