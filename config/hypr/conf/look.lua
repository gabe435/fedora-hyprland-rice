-- Monitor, visual e animações — v3 ("pro"), Catppuccin Mocha

hl.monitor({ output = "eDP-1", mode = "preferred", position = "auto", scale = 1.25 })
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })

hl.env("XCURSOR_THEME", "catppuccin-mocha-mauve-cursors")
hl.env("HYPRCURSOR_THEME", "catppuccin-mocha-mauve-cursors")
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")
hl.env("MOZ_ENABLE_WAYLAND", "1")

hl.config({
    general = {
        gaps_in     = 6,
        gaps_out    = 12,
        border_size = 3,
        col = {
            -- Gradiente de 3 cores que GIRA em volta da janela ativa (animação "borderangle")
            active_border   = { colors = { rgba(C.mauve), rgba(C.pink), rgba(C.blue), rgba(C.mauve) }, angle = 45 },
            inactive_border = rgba(C.surface0, "cc"),
        },
        resize_on_border = true,
        allow_tearing    = false,
        layout           = "dwindle",
        snap = { enabled = true, window_gap = 12, monitor_gap = 12 },
    },

    decoration = {
        rounding       = 14,
        rounding_power = 2.5,          -- cantos "squircle" (mais suaves que círculo)
        active_opacity   = 1.0,
        inactive_opacity = 0.92,
        fullscreen_opacity = 1.0,

        dim_inactive = true,           -- janelas sem foco levemente escurecidas
        dim_strength = 0.08,
        dim_special  = 0.35,           -- fundo escurece quando abre o scratchpad

        shadow = {
            enabled        = true,
            range          = 22,
            render_power   = 3,
            offset         = { 0, 6 },
            color          = 0x9911111b,
            color_inactive = 0x5511111b,
        },

        -- Brilho colorido em volta da janela ativa
        glow = {
            enabled        = true,
            range          = 14,
            render_power   = 3,
            color          = rgba(C.mauve, "55"),
            color_inactive = rgba(C.mauve, "00"),
        },

        blur = {
            enabled           = true,
            size              = 6,
            passes            = 2,
            new_optimizations = true,
            noise             = 0.02,
            contrast          = 1.0,
            brightness        = 0.9,
            vibrancy          = 0.25,
            vibrancy_darkness = 0.2,
            popups            = true,
            special           = true,
        },

        -- Janelas "gelatina" ao arrastar (estilo Compiz)
        wobble = {
            enabled   = false,
            stiffness = 0.6,
            damping   = 0.5,
            intensity = 0.7,
        },
    },

    animations = { enabled = true, workspace_wraparound = true },

    dwindle = { preserve_split = true },
    master  = { new_status = "master" },

    misc = {
        force_default_wallpaper  = 0,
        disable_hyprland_logo    = true,
        disable_splash_rendering = true,
        mouse_move_enables_dpms  = true,
        key_press_enables_dpms   = true,
        focus_on_activate        = true,
    },
})

------------------------------------------------------------------
-- CURVAS
------------------------------------------------------------------
hl.curve("md3_decel",  { type = "bezier", points = { {0.05, 0.7},  {0.1, 1}    } })  -- Material 3
hl.curve("md3_accel",  { type = "bezier", points = { {0.3, 0},     {0.8, 0.15} } })
hl.curve("overshot",   { type = "bezier", points = { {0.05, 0.9},  {0.1, 1.1}  } })  -- passa do ponto e volta
hl.curve("smoothOut",  { type = "bezier", points = { {0.36, 0},    {0.66, -0.56} } })
hl.curve("smoothIn",   { type = "bezier", points = { {0.25, 1},    {0.5, 1}    } })
hl.curve("easeOutExpo",{ type = "bezier", points = { {0.16, 1},    {0.3, 1}    } })
hl.curve("linear",     { type = "bezier", points = { {0, 0},       {1, 1}      } })
hl.curve("bouncy",     { type = "spring", mass = 1, stiffness = 180, damping = 14 })   -- mola com quique
hl.curve("snappy",     { type = "spring", mass = 1, stiffness = 260, damping = 22 })

------------------------------------------------------------------
-- ANIMAÇÕES
------------------------------------------------------------------
-- Janelas: abrem "saltando" com mola, fecham encolhendo e sumindo
hl.animation({ leaf = "windowsIn",   enabled = true, speed = 5,   bezier = "easeOutExpo", style = "gnomed" })
hl.animation({ leaf = "windowsOut",  enabled = true, speed = 3.5, bezier = "md3_accel",   style = "gnomed" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 5,   bezier = "easeOutExpo", style = "slide" })

-- Fades
hl.animation({ leaf = "fadeIn",      enabled = true, speed = 3,   bezier = "md3_decel" })
hl.animation({ leaf = "fadeOut",     enabled = true, speed = 3,   bezier = "md3_accel" })
hl.animation({ leaf = "fadeSwitch",  enabled = true, speed = 5,   bezier = "md3_decel" })
hl.animation({ leaf = "fadeDim",     enabled = true, speed = 5,   bezier = "md3_decel" })

-- Borda: troca de cor suave + gradiente girando sem parar
hl.animation({ leaf = "border",      enabled = true, speed = 6,   bezier = "md3_decel" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 80,  bezier = "linear",    style = "loop" })

-- Camadas (barra, rofi, notificações, menu de energia)
hl.animation({ leaf = "layersIn",      enabled = true, speed = 4,   spring = "snappy",   style = "popin 85%" })
hl.animation({ leaf = "layersOut",     enabled = true, speed = 2.5, bezier = "md3_accel", style = "popin 90%" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true, speed = 3,   bezier = "md3_decel" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 2.5, bezier = "md3_accel" })

-- Workspaces: deslizam com fade e "quique" no fim; scratchpad desce de cima
hl.animation({ leaf = "workspaces",       enabled = true, speed = 6,   bezier = "overshot",    style = "slidefade 25%" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 5,   bezier = "easeOutExpo", style = "slidefadevert 40%" })

hl.animation({ leaf = "zoomFactor", enabled = true, speed = 7, bezier = "md3_decel" })

------------------------------------------------------------------
-- BLUR / ANIMAÇÃO POR CAMADA
------------------------------------------------------------------
-- waybar: ignore_alpha alto evita o "halo" cinza nas bordas arredondadas sobre fundo claro
hl.layer_rule({ name = "blur-waybar", match = { namespace = "^waybar$" }, blur = true, ignore_alpha = 0.6 })
for _, ns in ipairs({ "rofi", "swaync-control-center", "swaync-notification-window", "logout_dialog" }) do
    hl.layer_rule({ name = "blur-" .. ns, match = { namespace = "^" .. ns .. "$" }, blur = true, ignore_alpha = 0.2 })
end
-- wallpaper novo entra com fade por cima do antigo (troca suave)
hl.layer_rule({ name = "anim-wall", match = { namespace = "^mpvpaper$" }, animation = "fade" })
hl.layer_rule({ name = "anim-waybar",  match = { namespace = "^waybar$" },  animation = "slide top" })
hl.layer_rule({ name = "anim-swaync",  match = { namespace = "^swaync-control-center$" }, animation = "slide right" })
hl.layer_rule({ name = "dim-rofi",     match = { namespace = "^rofi$" },    dim_around = true })
hl.layer_rule({ name = "dim-wlogout",  match = { namespace = "^logout_dialog$" }, dim_around = true })
