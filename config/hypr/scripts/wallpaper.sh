#!/bin/bash
# Aplica o papel de parede do Hyprland com mpvpaper (imagem OU vídeo).
# Uso: wallpaper.sh            -> reaplica o último escolhido (usado no login)
#      wallpaper.sh <arquivo>  -> aplica e lembra o arquivo
# A troca é suave: o novo entra com fade (regra de camada "mpvpaper" no look.lua)
# por cima do antigo, que só é fechado depois.

STATE="$HOME/.local/state/wallpaper/atual"
# padrão: primeira imagem encontrada nas pastas de wallpaper
PADRAO="$(find "$HOME/Pictures/Wallpapers" "$HOME/.local/share/backgrounds" -maxdepth 1 -type f \( -iname "*.jpg" -o -iname "*.png" -o -iname "*.webp" \) 2>/dev/null | sort | head -1)"
mkdir -p "$(dirname "$STATE")"

if [ -n "$1" ]; then
    WALL="$(realpath "$1")"
    printf '%s\n' "$WALL" > "$STATE"
else
    WALL="$(cat "$STATE" 2>/dev/null)"
fi
[ -f "$WALL" ] || WALL="$PADRAO"

case "${WALL,,}" in
    *.mp4|*.webm|*.mkv|*.mov|*.avi|*.gif)
        # vídeo: decodificação pela GPU Intel (VA-API), sem som, em loop
        OPTS="no-audio loop hwdec=vaapi panscan=1.0"
        # -p: pausa quando o fundo não aparece · -a full: pausa com app em tela cheia
        FLAGS=(-p -a full) ;;
    *)
        OPTS="no-audio --image-display-duration=inf --panscan=1.0"
        FLAGS=() ;;
esac

ANTIGOS=$(pgrep -x mpvpaper)
mpvpaper "${FLAGS[@]}" -o "$OPTS" '*' "$WALL" >/dev/null 2>&1 &
disown
if [ -n "$ANTIGOS" ]; then
    sleep 1.2          # espera o novo aparecer (fade) antes de fechar o antigo
    kill $ANTIGOS 2>/dev/null
fi
