-- Jogos (Etapa 4): regras automáticas + "Modo Jogo" (Super + G)

-- Permite tearing (menos atraso) só nas janelas marcadas como "immediate"
hl.config({ general = { allow_tearing = true } })

-- Jogos da Steam (steam_app_*), gamescope e Proton: sem atraso extra
hl.window_rule({ name = "game-immediate", match = { class = "^(steam_app_.*|gamescope)$" }, immediate = true })

-- Tela não bloqueia/apaga enquanto QUALQUER janela estiver em tela cheia (jogos, vídeos)
hl.window_rule({ name = "idle-fullscreen", match = { class = ".*" }, idle_inhibit = "fullscreen" })

-- Janelas secundárias da Steam (amigos, configurações, pop-ups) flutuam
hl.window_rule({ name = "steam-dialogs", match = { class = "^steam$", title = "negative:^Steam$" }, float = true })

-- Modo Jogo: ativo enquanto o arquivo de estado existir (scripts/gamemode-toggle.sh)
local estado = os.getenv("HOME") .. "/.local/state/hypr-modo-jogo"
local f = io.open(estado, "r")
if f then
    f:close()
    hl.config({
        animations = { enabled = false },
        general    = { gaps_in = 0, gaps_out = 0, border_size = 1 },
        decoration = {
            rounding = 0,
            dim_inactive = false,
            inactive_opacity = 1.0,
            blur   = { enabled = false },
            shadow = { enabled = false },
            glow   = { enabled = false },
        },
    })
end
