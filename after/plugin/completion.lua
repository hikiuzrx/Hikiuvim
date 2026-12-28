-- blink.cmp: fast fuzzy completion, no AI.
-- Ranking: exact match > fuzzy score (with frecency + proximity boosts) > LSP sort order.
-- Sources, best first: lazydev (Lua only) > LSP > path > snippets > open buffers > project (ripgrep).
-- Git messages / PR bodies also get #issues, #PRs, @mentions and :commits.

require("colorful-menu").setup({})

local function git_buffer()
    return vim.tbl_contains({ "gitcommit", "octo", "NeogitCommitMessage" }, vim.bo.filetype)
end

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
        -- Accepting in the middle of a word replaces the whole word, not just the prefix.
        keyword = { range = "full" },
        trigger = {
            show_on_backspace_in_keyword = true, -- fixing a typo re-opens the menu
        },
        list = { selection = { preselect = true, auto_insert = false } },
        accept = { auto_brackets = { enabled = true } },
        menu = {
            border = "rounded",
            draw = {
                treesitter = { "lsp" },
                -- colorful-menu merges label + signature with real syntax highlighting.
                columns = {
                    { "kind_icon" },
                    { "label", gap = 1 },
                    { "source_name" },
                },
                components = {
                    label = {
                        text = function(ctx) return require("colorful-menu").blink_components_text(ctx) end,
                        highlight = function(ctx) return require("colorful-menu").blink_components_highlight(ctx) end,
                    },
                    source_name = {
                        text = function(ctx) return "[" .. ctx.source_name .. "]" end,
                        highlight = "Comment",
                    },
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

    sources = {
        default = { "lsp", "path", "snippets", "buffer", "ripgrep", "git" },
        per_filetype = {
            lua = { inherit_defaults = true, "lazydev" },
        },
        providers = {
            lazydev = {
                name = "LazyDev",
                module = "lazydev.integrations.blink",
                score_offset = 100, -- exact Neovim/plugin API, always on top
            },
            lsp = {
                fallbacks = {}, -- keep buffer words available alongside LSP results
                score_offset = 5,
            },
            snippets = {
                -- no snippets right after `.`, `:` etc. (obj.| should list members, not snippets)
                should_show_items = function(ctx)
                    return ctx.trigger.initial_kind ~= "trigger_character"
                end,
            },
            buffer = {
                score_offset = -3,
                opts = {
                    -- words from every visible window, not only the current buffer
                    get_bufnrs = function()
                        return vim.tbl_filter(function(b)
                            return vim.bo[b].buftype == ""
                        end, vim.tbl_map(vim.api.nvim_win_get_buf, vim.api.nvim_list_wins()))
                    end,
                },
            },
            ripgrep = {
                name = "Project",
                module = "blink-ripgrep",
                score_offset = -6, -- below buffer words: a fallback for identifiers in other files
                max_items = 8,
                opts = {
                    prefix_min_len = 4,
                    project_root_marker = { ".git", "package.json", "go.mod", "Cargo.toml" },
                    backend = {
                        use = "gitgrep-or-ripgrep", -- respects .gitignore, fast in repos
                        ripgrep = { max_filesize = "500K", search_casing = "--smart-case" },
                    },
                },
            },
            git = {
                name = "Git",
                module = "blink-cmp-git",
                enabled = git_buffer,
                score_offset = 20,
            },
        },
    },

    cmdline = {
        keymap = { preset = "cmdline" },
        completion = {
            menu = { auto_show = function() return vim.fn.getcmdtype() == ":" end },
            ghost_text = { enabled = true },
        },
    },

    fuzzy = {
        implementation = "prefer_rust_with_warning",
        sorts = {
            -- Exact matches first, except plain text hits from the project search: a
            -- half-typed word often exists verbatim in some file and would beat real
            -- LSP results.
            function(a, b)
                local ea = a.exact and a.source_id ~= "ripgrep"
                local eb = b.exact and b.source_id ~= "ripgrep"
                if ea ~= eb then return ea end
            end,
            "score",
            "sort_text",
        },
        frecency = { enabled = true },  -- items you pick often float up
        use_proximity = true,           -- words near the cursor score higher
    },
})
