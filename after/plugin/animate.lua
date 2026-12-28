-- Animated cursor: the cursor leaves a short "smear" trail as it jumps.
require("smear_cursor").setup({
    cursor_color = "#ff7eb6",                 -- oxocarbon pink
    transparent_bg_fallback_color = "#161616", -- background is transparent (colors.lua)
    smear_between_buffers = true,
    smear_between_neighbor_lines = true,
    smear_insert_mode = true,
    scroll_buffer_space = true,
    stiffness = 0.7,
    trailing_stiffness = 0.5,
    distance_stop_animating = 0.5,
})

-- Smooth scrolling and window resizing. Cursor animation is left to smear-cursor,
-- and open/close is off so floating pickers (telescope, which-key) appear instantly.
local animate = require("mini.animate")
animate.setup({
    cursor = { enable = false },
    scroll = {
        timing = animate.gen_timing.cubic({ duration = 150, unit = "total" }),
        -- don't animate single-line scrolls (mouse wheel, j/k at screen edge)
        subscroll = animate.gen_subscroll.equal({
            predicate = function(total_scroll) return total_scroll > 1 end,
        }),
    },
    resize = { timing = animate.gen_timing.cubic({ duration = 100, unit = "total" }) },
    open = { enable = false },
    close = { enable = false },
})
