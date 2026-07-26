-- For More Help, Visit:
-- https://wiki.hypr.land/Configuring/Basics/Variables/ (Variables)
-- https://wiki.hypr.land/Configuring/Basics/Window-Rules/ (Window Rules)
-- https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/ (Workspace Rules)
-- https://wiki.hypr.land/Configuring/Basics/Window-Rules/#layer-rules (Layer Rules)


----------------
-- Decoration --
----------------

hl.config({
    general = {

        -- Gap Between Windows
        gaps_in  = 7,

        -- Gap Between Windows And Screen
        gaps_out = 10,

        -- Windows Border Size
        border_size = 3,
        
        col = {

            -- Active Windows Border Colors
            active_border   = { 
                colors = {
                    "rgb(0,204,255)",
                    "rgb(0,255,255)",
                    "rgb(51,103,209)"
                },
                    angle = 300
                },

            -- Inactive Windows Border Colors
            inactive_border = "rgba(595959aa)",
        },
        resize_on_border = false,
        allow_tearing = false,
    },

    decoration = {

        -- Windows Border Radius
        rounding       = 10,
        rounding_power = 2,

        -- Windows Transparency
        active_opacity   = 1.0,
        inactive_opacity = 1.0,
        
        -- Windows Shadows
        shadow = {
            enabled      = false,
            range        = 4,
            render_power = 3,
            color        = 0xee1a1a1a,
        },

        -- Windows Blur
        blur = {
            enabled   = true,
            size      = 5,
            passes    = 1,
            vibrancy  = 0.1696,
        },
    },
})


-- Ignore maximize requests from all apps
local suppressMaximizeRule = hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})


-- Fix some dragging issues with XWayland
hl.window_rule({
    name  = "fix-xwayland-drags",
    
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})


-- Blur Waybar
hl.layer_rule({
    name  = "waybar",
    match = { namespace = "^waybar$" },
    blur  = false,
    ignore_alpha = 0.5,
})

-- Blur Nwg-drawer
hl.layer_rule({
    name  = "nwg-drawer",
    match = { namespace = "^nwg-drawer$" },
    blur  = true,
})

-- Blur SwayOSD
hl.layer_rule({
    name  = "swayosd",
    match = { namespace = "^swayosd$" },
    blur  = true,
    ignore_alpha = 0.1,
})

-- Blur Swaync Control Center
hl.layer_rule({
    name  = "swaync-control-center",
    match = { namespace = "^swaync-control-center$" },
    blur  = true,
    ignore_alpha = 0.1,
})

-- Blur Swaync Notifications
hl.layer_rule({
    name  = "swaync-notification-window",
    match = { namespace = "^swaync-notification-window$" },
    blur  = true,
    ignore_alpha = 0.1,
})

-- Blur Swaync Notifications
hl.layer_rule({
    name  = "logout_dialog",
    match = { namespace = "^logout_dialog$" },
    blur  = true,
    ignore_alpha = 0.1,
})

-- Make the kitty run in FLOATING MODE when run from Sublime Text
hl.window_rule({
  match = { class = "sublime-run" },
  float = true,
  size = { "65%", "55%" },
  center = true,
})

hl.env("HYPRCURSOR_THEME", "Bibata-Modern-ice")
hl.env("HYPRCURSOR_SIZE", "24")
