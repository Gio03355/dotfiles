-- Visit https://wiki.hypr.land/Configuring/Basics/Variables/#input for more help


hl.config({
    input = {

        -- Keyboard Language
        kb_layout  = "us",

        -- Keyboard Variant (Leave "" Empty for QWERTY)
        kb_variant = "",

        -- Keyboard Hardware Model (Leave "" Empty in order for Hyprland to Autodetect it)
        kb_model   = "",

        -- Custom Keyboard Mapping
        kb_options = "",


        kb_rules   = "",

        -- 1: Focus Follows Mouse
        -- 0: Manually Select The Window To Focus (Like Windows)
        follow_mouse = 1,

        -- Mouse Speed -1.0 < x < 1.0
        -- 0: Hardware Native DPI Precision
        sensitivity = 0,

        touchpad = {

            -- True: Like Windows
            -- False: Like MacOS
            natural_scroll = true,
        }
    }
})