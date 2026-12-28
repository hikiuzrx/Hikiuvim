-- Git workflow: Neogit (UI + branch graph), Diffview (compare / history / merge),
-- git-conflict (inline conflict picking), Octo (GitHub pull requests via `gh`).
local map = function(lhs, rhs, desc) vim.keymap.set("n", lhs, rhs, { desc = desc }) end

-- ── Diffview ────────────────────────────────────────────────────────────────
require("diffview").setup({
    enhanced_diff_hl = true,
    view = {
        merge_tool = { layout = "diff3_mixed", disable_diagnostics = true },
    },
})

-- ── Neogit ──────────────────────────────────────────────────────────────────
local neogit = require("neogit")
neogit.setup({
    graph_style = "unicode",
    integrations = { diffview = true, telescope = true },
})

-- ── git-conflict ───────────────────────────────────────────────────────────
-- In a conflicted file: co = ours, ct = theirs, cb = both, c0 = none, ]x / [x = next / prev
---@diagnostic disable-next-line: missing-fields
require("git-conflict").setup({
    default_mappings = true,
    disable_diagnostics = true,
})

-- ── Octo (GitHub PRs) ───────────────────────────────────────────────────────
require("octo").setup({
    picker = "telescope",
    enable_builtin = true,
    default_merge_method = "squash",
})

-- Pick a branch with Telescope, then diff it against the current HEAD in Diffview.
local function compare_branch()
    local actions = require("telescope.actions")
    local state = require("telescope.actions.state")
    require("telescope.builtin").git_branches({
        prompt_title = "Compare HEAD with…",
        attach_mappings = function(prompt_bufnr)
            actions.select_default:replace(function()
                local entry = state.get_selected_entry()
                actions.close(prompt_bufnr)
                if entry then vim.cmd("DiffviewOpen " .. entry.value .. "...HEAD") end
            end)
            return true
        end,
    })
end

-- ── Keymaps (<leader>g) ─────────────────────────────────────────────────────
map("<leader>gg", function() neogit.open() end, "Neogit status")
map("<leader>gc", function() neogit.open({ "commit" }) end, "Commit")
map("<leader>gb", function() require("telescope.builtin").git_branches() end, "Switch branch")
map("<leader>gl", neogit.action("log", "log_all_branches", { "--graph", "--decorate" }), "Branch graph (all branches)")
map("<leader>gC", compare_branch, "Compare branch with HEAD")
map("<leader>gd", "<cmd>DiffviewOpen<cr>", "Diff working tree")
map("<leader>gq", "<cmd>DiffviewClose<cr>", "Close diff view")
map("<leader>gh", "<cmd>DiffviewFileHistory %<cr>", "File history")
map("<leader>gH", "<cmd>DiffviewFileHistory<cr>", "Repo history")
map("<leader>gm", "<cmd>DiffviewOpen<cr>", "Merge tool (3-way, during a merge)")
map("<leader>gx", "<cmd>GitConflictListQf<cr>", "List conflicts (quickfix)")

map("<leader>gpc", "<cmd>Octo pr create<cr>", "Create PR")
map("<leader>gpl", "<cmd>Octo pr list<cr>", "List PRs")
map("<leader>gps", "<cmd>Octo pr search<cr>", "Search PRs")
map("<leader>gpr", "<cmd>Octo review start<cr>", "Start review")
map("<leader>gpk", "<cmd>Octo pr checks<cr>", "PR checks (CI)")
map("<leader>gpb", "<cmd>Octo pr browser<cr>", "Open PR in browser")

local ok, wk = pcall(require, "which-key")
if ok and wk.add then
    wk.add({
        { "<leader>g", group = "git" },
        { "<leader>gp", group = "pull requests" },
    })
end
