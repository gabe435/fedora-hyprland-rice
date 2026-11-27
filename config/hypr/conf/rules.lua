-- Regras de janela

hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})

hl.window_rule({
    name  = "fix-xwayland-drags",
    match = { class = "^$", title = "^$", xwayland = true, float = true, fullscreen = false, pin = false },
    no_focus = true,
})

-- Utilitários abrem flutuando
for _, cls in ipairs({ "org.pulseaudio.pavucontrol", "blueman-manager", "nm-connection-editor",
                       "nwg-look", "qt6ct", "kvantummanager", "swappy", "hyprland-run", "zenity" }) do
    hl.window_rule({
        name  = "float-" .. cls,
        match = { class = "^(" .. (cls:gsub("%.", "\\.")) .. ")$" },
        float = true,
    })
end
