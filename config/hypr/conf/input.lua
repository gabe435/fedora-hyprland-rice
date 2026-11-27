-- Teclado br/us, touchpad e gestos

hl.config({
    input = {
        kb_layout  = "br,us",
        kb_variant = ",",
        kb_options = "",

        numlock_by_default = true,
        repeat_rate  = 35,
        repeat_delay = 300,

        follow_mouse = 1,
        sensitivity  = 0,

        touchpad = {
            natural_scroll       = true,
            tap_to_click         = true,
            disable_while_typing = true,
            clickfinger_behavior = true,
        },
    },
})

-- 3 dedos na horizontal: trocar de workspace
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
