hl.config({
    general = {
        gaps_in = 5,

        gaps_out = {
            top = 44,
            left = 10,
            right = 10,
            bottom = 10
        },

        border_size = 0,
        resize_on_border = false,
        allow_tearing = false,

        layout = "dwindle"
    },

    decoration = {
        rounding = 10,
        rounding_power = 2,

        active_opacity = 1.0,
        inactive_opacity = 1.0,

        shadow = { enabled = false },

        blur = {
            enabled = true,
            size = 5,
            passes = 2,

            vibrancy = 0.1696
        }
    },

    animations = { enabled = true },

    dwindle = { preserve_split = true },
    master  = { new_status = "master" },
    scrolling = { fullscreen_on_one_column = true, },

    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo = true
    },

    input = {
        kb_layout  = "us",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        follow_mouse = 1,

        accel_profile = "flat",
        sensitivity = 0,

        touchpad = { natural_scroll = false }
    }
})
