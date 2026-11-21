-- This is the completion plugin
vim.pack.add({
    { src = "https://github.com/saghen/blink.cmp", version = vim.version.range("*"), name = "blink.cmp" },
})

require("blink.cmp").setup({
    keymap = {
       preset = "super-tab",
        
       -- Completion Selection
       ["<Up>"] = { "select_prev", "fallback" },
       ["<Down>"] = { "select_next", "fallback" },

       -- Scroll Docs
       ["<C-b>"] = { "scroll_documentation_up", "fallback" },
       ["<C-f>"] = { "scroll_documentation_down", "fallback" },

       -- Toggle Signature
       ["<C-k>"] = { "show_signature", "hide_signature", "fallback" },
   },
   appearance = {
       nerd_font_variant = "mono",
   },
   sources = {
       default = { "lsp", "path", "snippets", "buffer" },
   },
   -- Prefer the Rust fuzzy finder (faster than default Lua
   fuzzy = { implementation = "prefer_rust_with_warning" },

   completion = {
       keyword = { range = "prefix" },
       menu = { draw = { treesitter = { "lsp" }, }, },
       trigger = { show_on_trigger_character = true },
       documentation = { auto_show = true },
   },

   signature = { enabled = true },
})
