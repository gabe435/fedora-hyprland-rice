#!/usr/bin/env bash
# Toggles da Central de Controle (swaync). Uso: toggle.sh <wifi|bt|night|mic> [status]
case "$1" in
  wifi)  on() { [ "$(nmcli radio wifi)" = enabled ]; }
         flip() { on && nmcli radio wifi off || nmcli radio wifi on; } ;;
  bt)    on() { bluetoothctl show | grep -q "Powered: yes"; }
         flip() { on && bluetoothctl power off || bluetoothctl power on; } ;;
  night) on() { pgrep -x hyprsunset >/dev/null; }
         flip() { on && pkill -x hyprsunset || (setsid hyprsunset -t 4500 >/dev/null 2>&1 &); } ;;
  mic)   on() { wpctl get-volume @DEFAULT_AUDIO_SOURCE@ | grep -q MUTED; }
         flip() { wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle; } ;;
  *) exit 1 ;;
esac
if [ "$2" = status ]; then on && echo true || echo false; else flip >/dev/null 2>&1; fi
