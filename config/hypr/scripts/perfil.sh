#!/bin/bash
# Troca o perfil de energia (usado pelo GameMode). Uso: perfil.sh jogo|normal
P="--system --dest net.hadess.PowerProfiles --object-path /net/hadess/PowerProfiles"
set_p() { gdbus call $P --method org.freedesktop.DBus.Properties.Set net.hadess.PowerProfiles ActiveProfile "<'$1'>" >/dev/null; }
AC=$(cat /sys/class/power_supply/ADP0/online 2>/dev/null)
case "$1" in
  jogo)
    if [ "$AC" = 1 ]; then set_p performance; MSG="Perfil: Desempenho (na tomada)"
    else MSG="Na bateria: perfil Equilibrado mantido"; fi
    notify-send -a GameMode -u low "󰊴  GameMode ativado" "$MSG" ;;
  normal)
    set_p balanced
    notify-send -a GameMode -u low "󰊴  GameMode desativado" "Perfil: Equilibrado" ;;
esac
