local capabilities = require('blink.cmp').get_lsp_capabilities()
local mason_lsp = require("mason-lspconfig")
local uv = vim.uv

require("mason").setup()

-- mason-lspconfig v2 dropped `handlers`: installed servers are auto-enabled via
-- vim.lsp.enable(), so per-server options go through vim.lsp.config().
vim.lsp.config("*", { capabilities = capabilities })

local venv_path = vim.fn.getcwd() .. "/.venv/bin/python3"
if uv.fs_stat(venv_path) then
    vim.lsp.config("pyright", { settings = { python = { pythonPath = venv_path } } })
end

-- Teach lua_ls about Neovim's runtime so `vim` isn't flagged as an undefined global.
vim.lsp.config("lua_ls", {
    settings = {
        Lua = {
            runtime = { version = "LuaJIT" },
            diagnostics = { globals = { "vim" } },
            workspace = {
                checkThirdParty = false,
                library = { vim.env.VIMRUNTIME, "${3rd}/luv/library" },
            },
            telemetry = { enable = false },
        },
    },
})

vim.lsp.config("zls", {
    settings = {
        zls = {
            enable_inlay_hints = true,
            enable_snippets = true,
            warn_style = true,
        }
    }
})

-- Docker files. Compose: docker_compose_language_service only attaches to the
-- `yaml.docker-compose` filetype (yamlls still attaches since it matches yaml.*).
vim.filetype.add({
    pattern = {
        ["docker%-compose.*%.ya?ml"] = "yaml.docker-compose",
        ["compose.*%.ya?ml"] = "yaml.docker-compose",
        -- Neovim only knows capitalised `Dockerfile.*`; lowercase `dockerfile.dev`
        -- would otherwise fall through to `conf` and get no dockerls.
        ["[Dd]ockerfile[%.%-_].+"] = "dockerfile",
        [".+%.[Dd]ockerfile"] = "dockerfile",
        ["[Cc]ontainerfile.*"] = "dockerfile",
    },
})
vim.lsp.config("yamlls", {
    filetypes = { "yaml", "yaml.docker-compose", "yaml.gitlab" },
})

mason_lsp.setup({
    ensure_installed = {
        "clangd", "gopls", "pyright", "ts_ls", "jdtls",
        "lua_ls", "html", "cssls", "emmet_ls", "dockerls",
        "docker_compose_language_service",
        "yamlls", "prismals", "sqls", "zls"
    },
})

vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(event)
        local opts = { buffer = event.buf }
        vim.keymap.set('n', 'K',           vim.lsp.buf.hover,        opts)
        vim.keymap.set('n', 'gd',          vim.lsp.buf.definition,   opts)
        vim.keymap.set('n', 'gr',          vim.lsp.buf.references,   opts)
        vim.keymap.set('n', '<leader>rn',  vim.lsp.buf.rename,       opts)
        vim.keymap.set({ 'n', 'x' }, '<leader>ca', vim.lsp.buf.code_action, opts)
        vim.keymap.set('n', '<leader>d',   vim.diagnostic.open_float, opts)
        vim.keymap.set('n', '[d', function() vim.diagnostic.jump({ count = -1, float = true }) end, opts)
        vim.keymap.set('n', ']d', function() vim.diagnostic.jump({ count = 1, float = true }) end, opts)
    end,
})

vim.diagnostic.config({
    virtual_text = true,
    signs = true,
    underline = true,
    update_in_insert = true, -- show diagnostics live while typing in insert mode
    severity_sort = true,
})
