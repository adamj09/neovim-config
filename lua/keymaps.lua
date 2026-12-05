local opts = { noremap = true, silent = true }

-- Normal Mode --

-- Window navigation
vim.keymap.set('n', '<C-h>', '<C-w>h', opts)
vim.keymap.set('n', '<C-j>', '<C-w>j', opts)
vim.keymap.set('n', '<C-k>', '<C-w>k', opts)
vim.keymap.set('n', '<C-l>', '<C-w>l', opts)

-- Resize windows using arrows (resize by 2 lines)
vim.keymap.set('n', '<C-up>', ":resize -2 <CR>", opts)
vim.keymap.set('n', '<C-down>', ":resize +2 <CR>", opts)
vim.keymap.set('n', '<C-left>', ":vertical resize -2 <CR>", opts)
vim.keymap.set('n', '<C-right>', ":vertical resize +2 <CR>", opts)

-- Neotree
vim.keymap.set("n", "<leader>t", function ()
    if vim.bo.filetype == "neo-tree" then
        vim.cmd.wincmd("p")
    else
        vim.cmd("Neotree focus")
    end
end)
vim.keymap.set("n", "<leader>c", ":Neotree close <CR>", opts)

-- Conform
vim.keymap.set({ "n", "v" }, "<leader>f", function ()
    require("conform").format({ async = true, lsp_format = "fallback" })
end)

-- CCC
vim.keymap.set("n", "<leader>m", ":CccPick <CR>", opts)

-- Visual Mode --

vim.keymap.set('v', '<', '<gv', opts)
vim.keymap.set('v', '>', '>gv', opts)
