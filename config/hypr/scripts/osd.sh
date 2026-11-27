#!/bin/bash
# OSD de volume/brilho via swaync (notificação com barra de progresso que se substitui)
# Uso: osd.sh vol-up | vol-down | vol-mute | mic-mute | bri-up | bri-down

notify() { # $1=id $2=ícone $3=título $4=valor(0-100)
    notify-send -a osd -u low -t 1200 \
        -h string:x-canonical-private-synchronous:"$1" \
        -h int:value:"$4" "$2  $3" "$4%"
}

vol()  { wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{printf "%d", $2*100}'; }
muted(){ wpctl get-volume @DEFAULT_AUDIO_SINK@ | grep -q MUTED; }

case "$1" in
    vol-up)   wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+ ; notify vol 󰕾 Volume "$(vol)" ;;
    vol-down) wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-      ; notify vol 󰖀 Volume "$(vol)" ;;
    vol-mute) wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle
              if muted; then notify vol 󰝟 "Mudo" 0; else notify vol 󰕾 Volume "$(vol)"; fi ;;
    mic-mute) wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle
              if wpctl get-volume @DEFAULT_AUDIO_SOURCE@ | grep -q MUTED
              then notify mic 󰍭 "Microfone mudo" 0
              else notify mic 󰍬 "Microfone ligado" 100; fi ;;
    bri-up)   brightnessctl -q -e4 -n2 set 5%+ ; notify bri 󰃠 Brilho "$(brightnessctl -m | cut -d, -f4 | tr -d %)" ;;
    bri-down) brightnessctl -q -e4 -n2 set 5%- ; notify bri 󰃞 Brilho "$(brightnessctl -m | cut -d, -f4 | tr -d %)" ;;
esac
