-- For More Help, Visit:
-- https://wiki.hypr.land/Configuring/Layouts/Dwindle-Layout/ (Dwindle)
-- https://wiki.hypr.land/Configuring/Layouts/Master-Layout/ (Master)
-- https://wiki.hypr.land/Configuring/Layouts/Scrolling-Layout/ (Scrolling)
-- https://wiki.hypr.land/Configuring/Layouts/Monocle-Layout/ (Monocle)

-- The original ricer preferred the Dwindle Layout and didn't bother configure other layouts..
-- If you wish other layouts, use the links above for more help.


hl.config({

    general = {

        -- Dwindle, Master, Scrolling, Monocle
        layout = "dwindle"
    },

    --------------------
    -- Dwindle Config --
    --------------------

    dwindle = {

        -- When False And Resizing Window, The Spilt Will Change 
        preserve_split = true,

        -- 0 Split Follows Mouse (Only Left & Right)
        -- 1 Split Left
        -- 2 Split Right
        force_split = 0,

        -- Split Follows Mouse Position (Even Top & Bottom)
        smart_split= false,

        -- 1: New & Old Window 50/50
        -- <1: New < Old
        -- >1: New > Old
        default_split_ratio = 1.0,

        -- Scale Of Windows Inside The Special Workspace
        -- Special Workspace Disabled, So Changing The Values Won't Really Affect Anything.
        special_scale_factor = 1.0
    }
})