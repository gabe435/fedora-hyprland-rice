-- Atalhos. A lista legível fica em ~/Documents/Atalhos-Hyprland.md (Super + F1 mostra na tela).
-- Se mudar algo aqui, atualize também esse arquivo.

local mod = "SUPER"
local terminal    = "kitty"
local fileManager = "nautilus"
local browser     = "firefox"
local scripts     = os.getenv("HOME") .. "/.config/hypr/scripts/"

local function exec(cmd) return hl.dsp.exec_cmd(cmd) end

-- Apps
hl.bind(mod .. " + Return", exec(terminal),                          { desc = "Terminal" })
hl.bind(mod .. " + D",      exec("rofi -show drun"),                 { desc = "Lançador de apps" })
hl.bind(mod .. " + E",      exec(fileManager),                       { desc = "Arquivos" })
hl.bind(mod .. " + B",      exec(browser),                           { desc = "Navegador" })

-- Janelas
hl.bind(mod .. " + M",         exec(scripts .. "minimize.sh min"),     { desc = "Minimizar" })
hl.bind(mod .. " + SHIFT + M", exec(scripts .. "minimize.sh restore"), { desc = "Restaurar minimizada" })
hl.bind(mod .. " + Q",      hl.dsp.window.close(),                   { desc = "Fechar janela" })
hl.bind(mod .. " + F",      hl.dsp.window.fullscreen(),              { desc = "Tela cheia" })
hl.bind(mod .. " + V",      hl.dsp.window.float({ action = "toggle" }), { desc = "Flutuar" })
hl.bind(mod .. " + P",      hl.dsp.window.pseudo(),                  { desc = "Pseudo-tile" })
hl.bind(mod .. " + J",      hl.dsp.layout("togglesplit"),            { desc = "Alternar divisão" })

for _, dir in ipairs({ "left", "right", "up", "down" }) do
    hl.bind(mod .. " + " .. dir,           hl.dsp.focus({ direction = dir }))
    hl.bind(mod .. " + SHIFT + " .. dir,   hl.dsp.window.move({ direction = dir }))
end

-- Workspaces 1..10
for i = 1, 10 do
    local key = i % 10
    hl.bind(mod .. " + " .. key,           hl.dsp.focus({ workspace = i }))
    hl.bind(mod .. " + SHIFT + " .. key,   hl.dsp.window.move({ workspace = i }))
end
hl.bind(mod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Scratchpad
hl.bind(mod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Mouse: mover / redimensionar
hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Sistema
hl.bind(mod .. " + SHIFT + V", exec("cliphist list | rofi -dmenu -p 'Clipboard' | cliphist decode | wl-copy"), { desc = "Histórico do clipboard" })
hl.bind(mod .. " + N",         exec("swaync-client -t -sw"),       { desc = "Notificações" })
hl.bind(mod .. " + L",         exec("loginctl lock-session"),      { desc = "Bloquear" })
hl.bind(mod .. " + Escape",    exec("wlogout -b 5 -T 400 -B 400"), { desc = "Menu de energia" })
hl.bind(mod .. " + SHIFT + C", exec("hyprpicker -a"),              { desc = "Conta-gotas" })
hl.bind(mod .. " + space",     exec(scripts .. "kbd.sh next"), { desc = "Trocar teclado br/us" })
hl.bind(mod .. " + G",         exec(scripts .. "gamemode-toggle.sh"), { desc = "Modo Jogo" })
hl.bind(mod .. " + W",         exec(scripts .. "wallpick.sh"),     { desc = "Trocar wallpaper" })
hl.bind(mod .. " + F1",        exec(scripts .. "atalhos.sh"),      { desc = "Mostrar atalhos" })
hl.bind(mod .. " + SHIFT + R", hl.dsp.reload_config(),             { desc = "Recarregar config" })

-- Prints (salvos em ~/Pictures/Screenshots)
hl.bind("Print",         exec("hyprshot -m region --raw | swappy -f -"))
hl.bind("SHIFT + Print", exec("hyprshot -m output -o ~/Pictures/Screenshots"))

-- Teclas Fn: volume, brilho, mídia
-- (osd.sh muda o valor e mostra um indicador na tela)
hl.bind("XF86AudioRaiseVolume", exec(scripts .. "osd.sh vol-up"),   { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", exec(scripts .. "osd.sh vol-down"), { locked = true, repeating = true })
hl.bind("XF86AudioMute",        exec(scripts .. "osd.sh vol-mute"), { locked = true })
hl.bind("XF86AudioMicMute",     exec(scripts .. "osd.sh mic-mute"), { locked = true })
hl.bind("XF86MonBrightnessUp",  exec(scripts .. "osd.sh bri-up"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",exec(scripts .. "osd.sh bri-down"), { locked = true, repeating = true })
hl.bind("XF86AudioNext",  exec("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", exec("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  exec("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  exec("playerctl previous"),   { locked = true })
