#!/bin/bash
# Minimizar janelas no Hyprland (guarda no workspace escondido "special:minimized").
# Uso: minimize.sh min      -> minimiza a janela ativa          (Super + M)
#      minimize.sh restore  -> lista as minimizadas e restaura  (Super + Shift + M)
#      minimize.sh count    -> JSON para o contador da waybar
WS="special:minimized"
atualiza_barra() { pkill -RTMIN+9 -x waybar; }

case "$1" in
  min)
    A=$(hyprctl activewindow -j | jq -r '.address // empty')
    [ -z "$A" ] || [ "$A" = "null" ] && exit 0
    hyprctl dispatch "hl.dsp.window.move({ workspace = \"$WS\", follow = false, window = \"address:$A\" })" >/dev/null
    atualiza_barra ;;

  restore)
    pgrep -x rofi >/dev/null && { pkill -x rofi; exit 0; }
    mapfile -t JAN < <(hyprctl clients -j | jq -r --arg ws "$WS" \
        '.[] | select(.workspace.name == $ws) | "\(.address)\t\(.class)\t\(.title)"')
    if [ ${#JAN[@]} -eq 0 ]; then
        notify-send -a Janelas -u low "󰖰  Nenhuma janela minimizada"; exit 0
    fi
    ESC=$(for l in "${JAN[@]}"; do
            IFS=$'\t' read -r _ cls tit <<< "$l"
            icone=$(printf '%s' "$cls" | tr '[:upper:]' '[:lower:]')
            printf '%s\0icon\x1f%s\n' "$tit" "$icone"
          done | rofi -dmenu -i -show-icons -format i -p "󰖯  Restaurar")
    [ -z "$ESC" ] && exit 0
    A=$(cut -f1 <<< "${JAN[$ESC]}")
    W=$(hyprctl activeworkspace -j | jq -r .id)
    hyprctl dispatch "hl.dsp.window.move({ workspace = $W, window = \"address:$A\" })" >/dev/null
    hyprctl dispatch "hl.dsp.focus({ window = \"address:$A\" })" >/dev/null
    atualiza_barra ;;

  count)
    N=$(hyprctl clients -j | jq --arg ws "$WS" '[.[] | select(.workspace.name == $ws)] | length')
    if [ "$N" -gt 0 ]; then
        T=$(hyprctl clients -j | jq -r --arg ws "$WS" '[.[] | select(.workspace.name == $ws) | "• " + .title[0:40]] | join("\n")')
        jq -cn --arg n "󰖰  $N" --arg t "Minimizadas (clique para restaurar):
$T" '{text: $n, tooltip: $t, class: "has"}'
    else
        echo '{"text": "", "class": "empty"}'
    fi ;;
esac
