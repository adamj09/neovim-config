vim.lsp.enable({ "ty" })
vim.lsp.enable({ "clangd" })
vim.lsp.enable({ "rust-analyzer" })
vim.lsp.enable({ "jdtls" })
vim.lsp.enable({ "lua_ls" })
vim.lsp.enable({ "cssls" })
vim.lsp.enable({ "lemminx" })
vim.lsp.enable({ "glsl_analyzer" })
vim.lsp.enable({ "neocmake" })
vim.lsp.enable({ "jsonls" })
vim.lsp.enable({ "rust-analyzer" })

local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities.textDocument.completion.completionItem.snippetSupport = true

vim.lsp.config("jsonls", { capabilities = capabilities })
vim.lsp.config("neocmake", { capabilities = capabilities })
vim.lsp.config("cssls", { capabilities = capabilities })

-- Remove default keymap
vim.keymap.del("n", "grn")
vim.keymap.del("n", "gra")
vim.keymap.del("n", "grr")
vim.keymap.del("n", "gri")
vim.keymap.del("n", "gO")

-- Create new keymap
vim.api.nvim_create_autocmd("LspAttach", {
    callback = function ()
        local keymap = vim.keymap
        local lsp = vim.lsp
        local bufopts = { noremap = true, silent = true }

        keymap.set("n", "gr", lsp.buf.references, bufopts)
        keymap.set("n", "gd", lsp.buf.definition, bufopts)
        keymap.set("n", "<space>rn", lsp.buf.rename, bufopts)
        keymap.set("n", "K", lsp.buf.hover, bufopts)
        keymap.set("n", "<space>f", function ()
            vim.lsp.buf.format({ async = true })
        end, bufopts
        )
    end
})

vim.filetype.add({
    extension = {
        lua = function (path)
            if path:match("%.nvim%.lua$") then return "lua" end
            return vim.fs.root(path, function (n) return n:match("%.project%.json$") end) and "luau" or "lua"
        end
    }
})

vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
    pattern = "*.lua",
    callback = function (args)
        if vim.fs.root(args.buf, { ".luaurc", "default.project.json" }) then
            vim.bo[args.buf].filetype = "luau"
        end
    end
})
