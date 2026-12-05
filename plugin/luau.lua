vim.pack.add({
    { src = "https://github.com/lopi-py/luau-lsp.nvim", name = "luau-lsp" },
    { src = "https://github.com/nvim-lua/plenary.nvim" }
})

require("luau-lsp").setup({
    platform = { type = "roblox" },
    sourcemap = { enabled = true, autogenerate = true, rojo_project_file = "default.project.json" }
})
