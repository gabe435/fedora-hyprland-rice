#!/bin/bash
# Super + F1: mostra a tabela de atalhos (do arquivo Markdown) no rofi
grep -E '^\| ' "$HOME/Documents/Atalhos-Hyprland.md" \
  | grep -vE '^\| *(Atalho|Tempo|---)' \
  | sed -E 's/^\| *//; s/ *\| *$//; s/ *\| */  →  /; s/`//g' \
  | rofi -dmenu -i -p "Atalhos" -theme-str 'window {width: 50%;} listview {lines: 16;}' >/dev/null
