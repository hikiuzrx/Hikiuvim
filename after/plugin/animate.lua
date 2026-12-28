-- Animated cursor: the cursor leaves a short "smear" trail as it jumps.
require("smear_cursor").setup({
    cursor_color = "#ff7eb6",                  -- oxocarbon pink
    transparent_bg_fallback_color = "#161616", -- background is transparent (colors.lua)
    -- Visible glide on every move, but the tail stays close to the head so it
    -- doesn't leave lingering afterimages.
    smear_between_buffers = true,
    smear_between_neighbor_lines = true,  -- animate j/k too
    smear_insert_mode = true,
    smear_to_cmd = false,                 -- no streak down to the : cmdline
    scroll_buffer_space = true,
    never_draw_over_target = true,        -- don't paint over the destination cell

    time_interval = 10,                   -- ~100 fps
    stiffness = 0.5,                      -- head glides (default 0.6)
    trailing_stiffness = 0.4,             -- tail follows closely: visible but short
    damping = 0.9,                        -- no wobble at the end
    distance_stop_animating = 0.1,
    max_length = 12,                      -- trail cap (default 25 caused long streaks)
    stiffness_insert_mode = 0.5,
    trailing_stiffness_insert_mode = 0.45,
})

-- Smooth scrolling and window resizing. Cursor animation is left to smear-cursor,
-- and open/close is off so floating pickers (telescope, which-key) appear instantly.
local animate = require("mini.animate")
animate.setup({
    cursor = { enable = false },
    scroll = {
        timing = animate.gen_timing.cubic({ duration = 1000, unit = "total" }),
        -- don't animate single-line scrolls (mouse wheel, j/k at screen edge)
        subscroll = animate.gen_subscroll.equal({
            predicate = function(total_scroll) return total_scroll > 1 end,
        }),
    },
    resize = { timing = animate.gen_timing.cubic({ duration = 200, unit = "total" }) },
    open = { enable = false },
    close = { enable = false },
})
