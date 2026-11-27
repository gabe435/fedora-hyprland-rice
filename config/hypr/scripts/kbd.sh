#!/bin/bash
# Mostra o layout do teclado na waybar (BR/US). Atualizado por sinal (RTMIN+8).
case "$1" in
  next) hyprctl switchxkblayout all next >/dev/null; pkill -RTMIN+8 waybar; exit ;;
esac
km=$(hyprctl -j devices | jq -r '[.keyboards[] | select(.main == true)][0].active_keymap // .keyboards[0].active_keymap')
case "$km" in
  *Brazil*) echo '{"text":"BR","tooltip":"Teclado: Português (Brasil)\nClique ou Super+Espaço"}' ;;
  *English*|*US*) echo '{"text":"US","tooltip":"Teclado: Inglês (EUA)\nClique ou Super+Espaço"}' ;;
  *) echo "{\"text\":\"??\",\"tooltip\":\"$km\"}" ;;
esac
