#!/bin/bash
# Menu de Wi-Fi no rofi (substitui o nm-applet)
nmcli -t dev wifi rescan >/dev/null 2>&1 &

radio=$(nmcli radio wifi)
if [ "$radio" = enabled ]; then toggle="󰖪  Desligar Wi-Fi"; else toggle="󰖩  Ligar Wi-Fi"; fi

list=$(nmcli -t -f IN-USE,SIGNAL,SECURITY,SSID dev wifi list 2>/dev/null | awk -F: '
  $4 != "" && !seen[$4]++ {
    s=$2; icon = s>=80 ? "󰤨" : s>=60 ? "󰤥" : s>=40 ? "󰤢" : s>=20 ? "󰤟" : "󰤯";
    lock = ($3 == "" || $3 == "--") ? "󰦝" : "󰌾";
    cur = ($1 == "*") ? "  ✓" : "";
    printf "%s  %s  %s%s\n", icon, lock, $4, cur
  }')

choice=$(printf '%s\n%s\n%s' "$toggle" "󰒓  Configurações avançadas" "$list" \
  | rofi -dmenu -i -p "  Wi-Fi" -theme-str 'window {width: 30%;} listview {lines: 10;}')
[ -z "$choice" ] && exit 0

case "$choice" in
  *"Desligar Wi-Fi") nmcli radio wifi off; exit ;;
  *"Ligar Wi-Fi")    nmcli radio wifi on;  exit ;;
  *"Configurações avançadas") nm-connection-editor & exit ;;
esac

# extrai o SSID (remove ícones e o ✓)
ssid=$(echo "$choice" | sed -E 's/^[^ ]+  [^ ]+  //; s/  ✓$//')

if nmcli -t -f NAME connection show | grep -Fxq "$ssid"; then
  nmcli connection up id "$ssid" && notify-send -a wifi "󰖩  Wi-Fi" "Conectado a $ssid"
else
  if echo "$choice" | grep -q "󰌾"; then
    pass=$(rofi -dmenu -password -p "󰌾  Senha de $ssid" -theme-str 'window {width: 30%;} listview {lines: 0;}')
    [ -z "$pass" ] && exit 0
    nmcli dev wifi connect "$ssid" password "$pass" \
      && notify-send -a wifi "󰖩  Wi-Fi" "Conectado a $ssid" \
      || notify-send -a wifi -u critical "󰖪  Wi-Fi" "Falha ao conectar em $ssid"
  else
    nmcli dev wifi connect "$ssid" && notify-send -a wifi "󰖩  Wi-Fi" "Conectado a $ssid"
  fi
fi
