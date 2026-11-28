vim.pack.add({
    { src = "https://github.com/mason-org/mason.nvim", name = "mason" }
})

require("mason").setup({
    ui = {
        icons = {
            package_installed = "✓",
            package_pending = "➜",
            package_uninstalled = "✗"
        }
    },
    registries = {
        "github:mason-org/mason-registry",
        "github:Crashdummyy/mason-registry"
    }
})
