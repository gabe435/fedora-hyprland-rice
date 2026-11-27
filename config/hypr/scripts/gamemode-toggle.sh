#!/bin/bash
# Modo Jogo do Hyprland (Super + G): desliga animações, blur, sombras, brilho e espaços.
EST="$HOME/.local/state/hypr-modo-jogo"
mkdir -p "$(dirname "$EST")"
case "$1" in
  status)
    if [ -f "$EST" ]; then echo '{"text":"󰊴","tooltip":"Modo Jogo ligado (Super + G desliga)","class":"on"}'
    else echo '{"text":""}'; fi
    exit 0 ;;
esac
if [ -f "$EST" ]; then
    rm -f "$EST";  MSG="desligado — efeitos de volta"
else
    touch "$EST";  MSG="ligado — efeitos desligados para mais FPS"
fi
hyprctl reload config-only >/dev/null
pkill -RTMIN+10 -x waybar
notify-send -a "Modo Jogo" -u low "󰊴  Modo Jogo $MSG"
