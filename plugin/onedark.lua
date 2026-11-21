vim.pack.add({
    { src = "https://github.com/navarasu/onedark.nvim", name = "onedark" },
})

require("onedark").setup({
    style = "warmer",
    transparent = true,
})

require("onedark").load()
