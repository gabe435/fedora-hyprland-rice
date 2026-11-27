#!/bin/bash
# Seletor de papel de parede (Super + W): grade com miniaturas no rofi.
# Pastas lidas (coloque imagens/vídeos novos em qualquer uma delas):
PASTAS=(
    "$HOME/.local/share/backgrounds"   # imagens (as mesmas do GNOME)
    "$HOME/Pictures/Wallpapers"        # imagens
    "$HOME/Videos/Hidamari"            # vídeos (os mesmos do Hidamari no GNOME)
)
THUMBS="$HOME/.cache/wallpick"
ATUAL="$(cat "$HOME/.local/state/wallpaper/atual" 2>/dev/null)"
mkdir -p "$THUMBS" "$HOME/Pictures/Wallpapers"

pgrep -x rofi >/dev/null && { pkill -x rofi; exit 0; }

VIDEOS='.*\.\(mp4\|webm\|mkv\|mov\|gif\)$'

# Cartão "＋ Adicionar" (miniatura gerada uma vez)
ADD="$THUMBS/_adicionar.png"
[ -s "$ADD" ] || ffmpeg -y -loglevel error -f lavfi -i "color=c=0x313244:s=400x225" \
    -vf "drawbox=x=190:y=72:w=20:h=81:color=0xcba6f7:t=fill,drawbox=x=160:y=102:w=80:h=21:color=0xcba6f7:t=fill" \
    -frames:v 1 "$ADD"

adicionar() {
    local escolhidos f destino ultimo=""
    escolhidos=$(zenity --file-selection --multiple --separator=$'\n' \
        --title="Adicionar wallpapers (imagens ou vídeos)" \
        --file-filter="Imagens e vídeos | *.jpg *.jpeg *.png *.webp *.avif *.bmp *.gif *.mp4 *.webm *.mkv *.mov *.JPG *.PNG *.MP4" \
        --file-filter="Todos | *") || return
    while IFS= read -r f; do
        [ -f "$f" ] || continue
        if printf '%s' "${f,,}" | grep -q "$VIDEOS"; then destino="$HOME/Videos/Hidamari"
        else destino="$HOME/Pictures/Wallpapers"; fi
        mkdir -p "$destino"
        cp -n -- "$f" "$destino/" && ultimo="$destino/$(basename "$f")"
    done <<< "$escolhidos"
    [ -n "$ultimo" ] && notify-send -a Wallpaper "󰸉  Wallpaper" "Adicionado(s) ao seletor"
    WALLPICK_SEL="$ultimo" exec "$0"
}

mapfile -t ARQS < <(find "${PASTAS[@]}" -maxdepth 1 -type f \
    -iregex '.*\.\(jpe?g\|png\|webp\|avif\|bmp\|gif\|mp4\|webm\|mkv\|mov\)' 2>/dev/null | sort)

# Gera miniaturas que faltam (só na primeira vez por arquivo)
SELNOME="＋  Adicionar…"
NOMES=(); ICONES=()
for i in "${!ARQS[@]}"; do
    f="${ARQS[$i]}"
    t="$THUMBS/$(printf '%s' "$f" | md5sum | cut -c1-16).jpg"
    if [ ! -s "$t" ]; then
        case "${f,,}" in
            *.mp4|*.webm|*.mkv|*.mov|*.gif) ffmpeg -y -loglevel error -ss 2 -i "$f" -frames:v 1 -vf "scale=400:-1" "$t" ;;
            *) ffmpeg -y -loglevel error -i "$f" -frames:v 1 -vf "scale=400:-1" "$t" ;;
        esac
    fi
    nome="$(basename "${f%.*}" | sed -E 's/^[0-9]{4}(-[0-9]{2}){5}-//')"
    case "${f,,}" in *.mp4|*.webm|*.mkv|*.mov|*.gif) nome="󰕧  $nome" ;; esac
    [ "$f" = "${WALLPICK_SEL:-$ATUAL}" ] && SELNOME="$nome"
    NOMES+=("$nome"); ICONES+=("$t")
done

ESCOLHA=$({ printf '%s\0icon\x1f%s\n' "＋  Adicionar…" "$ADD"; for i in "${!NOMES[@]}"; do printf '%s\0icon\x1f%s\n' "${NOMES[$i]}" "${ICONES[$i]}"; done; } | rofi -dmenu -i -show-icons -format i -select "$SELNOME" \
    -p "󰸉  Wallpaper" -theme "$HOME/.config/rofi/wallpick.rasi")
[ -z "$ESCOLHA" ] && exit 0
if [ "$ESCOLHA" = 0 ]; then adicionar; exit 0; fi

exec "$HOME/.config/hypr/scripts/wallpaper.sh" "${ARQS[$((ESCOLHA - 1))]}"
