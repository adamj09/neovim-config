vim.pack.add({
    { src = "https://github.com/rachartier/tiny-inline-diagnostic.nvim", name = "tiny-inline-diagnostic" }
})

require("tiny-inline-diagnostic").setup({
    options = {
        multilines = {
            enabled = true,
            always_show = true
        }
    }
})
vim.diagnostic.config({ virtual_text = false })
