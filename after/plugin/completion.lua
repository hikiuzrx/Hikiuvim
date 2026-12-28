-- blink.cmp: fast fuzzy completion with docs, signature help and ghost text.
-- Keys match the previous nvim-cmp setup.
require("blink.cmp").setup({
    keymap = {
        preset = "none",
        ["<C-Space>"] = { "show", "show_documentation", "hide_documentation" },
        ["<CR>"]      = { "accept", "fallback" },
        ["<Tab>"]     = { "select_next", "snippet_forward", "fallback" },
        ["<S-Tab>"]   = { "select_prev", "snippet_backward", "fallback" },
        ["<C-b>"]     = { "scroll_documentation_up", "fallback" },
        ["<C-f>"]     = { "scroll_documentation_down", "fallback" },
        ["<C-e>"]     = { "hide", "fallback" },
        ["<C-k>"]     = { "show_signature", "hide_signature", "fallback" },
    },

    appearance = { nerd_font_variant = "mono" },

    completion = {
        list = { selection = { preselect = true, auto_insert = false } },
        accept = { auto_brackets = { enabled = true } },
        menu = {
            border = "rounded",
            draw = {
                treesitter = { "lsp" },
                columns = {
                    { "kind_icon" },
                    { "label", "label_description", gap = 1 },
                    { "kind" },
                },
            },
        },
        documentation = {
            auto_show = true,
            auto_show_delay_ms = 200,
            window = { border = "rounded" },
        },
        ghost_text = { enabled = true },
    },

    signature = { enabled = true, window = { border = "rounded" } },

    sources = { default = { "lsp", "path", "snippets", "buffer" } },

    cmdline = {
        keymap = { preset = "cmdline" },
        completion = {
            menu = { auto_show = function() return vim.fn.getcmdtype() == ":" end },
        },
    },

    fuzzy = { implementation = "prefer_rust_with_warning" },
})
