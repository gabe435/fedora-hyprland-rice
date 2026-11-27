#!/usr/bin/env bash
# Ações da Central de Controle: fecha o painel e executa. Uso: cc.sh <ação>
S=~/.config/hypr/scripts
swaync-client -cp >/dev/null
case "$1" in
  redes)   exec $S/wifi.sh ;;
  cor)     sleep 0.3; exec hyprpicker -a ;;
  wallpaper) sleep 0.3; exec $S/wallpick.sh ;;
  mixer)   exec pavucontrol ;;
  atalhos) exec $S/atalhos.sh ;;
  shot-area)   sleep 0.4; hyprshot -m region --raw | swappy -f - ;;
  shot-tela)   sleep 0.4; exec hyprshot -m output -o ~/Pictures/Screenshots ;;
  shot-janela) sleep 0.4; exec hyprshot -m window -o ~/Pictures/Screenshots ;;
  lock)    exec loginctl lock-session ;;
  logout)  exec hyprctl dispatch 'hl.dsp.exit()' ;;
  suspend) exec systemctl suspend ;;
  reboot)  exec systemctl reboot ;;
  off)     exec systemctl poweroff ;;
esac
