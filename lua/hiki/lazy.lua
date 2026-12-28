local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
    vim.fn.system({
        "git", "clone", "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable",
        lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    -- Core
    "nvim-lua/plenary.nvim",

    -- Theme (must load first)
    { "nyoom-engineering/oxocarbon.nvim", lazy = false, priority = 1000 },
    { "nvim-tree/nvim-web-devicons",     lazy = true },

    -- Dashboard
    { "goolord/alpha-nvim",              dependencies = { "nvim-tree/nvim-web-devicons" } },

    -- Status line
    { "nvim-lualine/lualine.nvim",       dependencies = { "nvim-tree/nvim-web-devicons" } },

    -- Indent guides (pinned to v2 API used in your config)
    { "lukas-reineke/indent-blankline.nvim", tag = "v2.20.8" },

    -- Search & Navigation
    {
        "nvim-telescope/telescope.nvim",
        branch = "master",
        dependencies = { "nvim-lua/plenary.nvim" },
    },
    {
        "ThePrimeagen/harpoon",
        dependencies = { "nvim-lua/plenary.nvim" },
    },
    {
        "nvim-tree/nvim-tree.lua",
        dependencies = { "nvim-tree/nvim-web-devicons" },
    },

    -- LSP stack
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
    "neovim/nvim-lspconfig",

    -- Completion (blink.cmp: fuzzy matching, docs, signature help, ghost text)
    {
        "saghen/blink.cmp",
        version = "1.*", -- release tag => prebuilt fuzzy-matcher binary
        dependencies = {
            "rafamadriz/friendly-snippets",
            "xzbdmw/colorful-menu.nvim",      -- treesitter-highlighted labels/signatures
            "mikavilpas/blink-ripgrep.nvim",  -- words from the whole project (ripgrep)
            "Kaiser-Yang/blink-cmp-git",      -- #issues/PRs, @mentions, commits in git messages
        },
    },
    {                                         -- accurate Neovim/plugin Lua API completion
        "folke/lazydev.nvim",
        ft = "lua",
        opts = { library = { { path = "${3rd}/luv/library", words = { "vim%.uv" } } } },
    },

    -- Animations
    "sphamba/smear-cursor.nvim", -- animated cursor trail
    "echasnovski/mini.animate",  -- smooth scroll, window open/close/resize

    -- Treesitter
    { "nvim-treesitter/nvim-treesitter", branch = "master", build = ":TSUpdate" },

    -- Markdown: GitHub-style preview inside Neovim (no browser)
    --   markview  -> renders headings/tables/code/checkboxes in-buffer
    --   image     -> draws real images via Kitty graphics protocol
    --   diagram   -> turns ```mermaid blocks into rendered images
    {
        "OXY2DEV/markview.nvim",
        lazy = false,
        dependencies = {
            "nvim-treesitter/nvim-treesitter",
            "nvim-tree/nvim-web-devicons",
        },
    },
    { "3rd/image.nvim" },
    { "3rd/diagram.nvim", dependencies = { "3rd/image.nvim" } },

    -- Utilities
    "mbbill/undotree",
    "windwp/nvim-autopairs", -- vim-closer removed: conflicts with nvim-autopairs

    -- Discord
    "andweeb/presence.nvim",

    -- WakaTime (coding time tracking)
    -- Only loads when a WakaTime key is configured, so other users aren't prompted.
    {
        "wakatime/vim-wakatime",
        lazy = false,
        cond = function()
            return vim.env.WAKATIME_API_KEY ~= nil
                or vim.uv.fs_stat(vim.fn.expand("~/.wakatime.cfg")) ~= nil
        end,
    },

    -- Git
    "lewis6991/gitsigns.nvim",
    "tpope/vim-fugitive",
    "sindrets/diffview.nvim",            -- branch compare, file history, 3-way merge
    {
        "NeogitOrg/neogit",               -- magit-style git UI + branch graph
        dependencies = { "nvim-lua/plenary.nvim", "sindrets/diffview.nvim" },
    },
    { "akinsho/git-conflict.nvim", version = "*" }, -- inline conflict resolution
    {
        "pwntester/octo.nvim",            -- GitHub PRs & reviews (uses `gh`)
        dependencies = { "nvim-lua/plenary.nvim", "nvim-telescope/telescope.nvim" },
    },

    -- Terminal
    { "akinsho/toggleterm.nvim", version = "*" },

    -- Formatting
    "stevearc/conform.nvim",

    -- LSP progress
    "j-hui/fidget.nvim",

    -- Keybinding hints
    "folke/which-key.nvim",

    -- Session management
    "folke/persistence.nvim",
}, {
    ui = { border = "rounded" },
    -- No plugin here needs LuaRocks (image.nvim uses the ImageMagick CLI), and building
    -- hererocks requires extra system headers, so keep it off for reliable installs.
    rocks = { enabled = false },
})
