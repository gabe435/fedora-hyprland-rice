#!/bin/bash
# Instala os pacotes do rice no Fedora (testado no Fedora 44).
# Uso:  sudo bash scripts/pacotes.sh            -> só o rice (Hyprland + apps)
#       sudo bash scripts/pacotes.sh --dev      -> + ferramentas de programação (Etapa 3)
#       sudo bash scripts/pacotes.sh --jogos    -> + jogos (Etapa 4)
#       sudo bash scripts/pacotes.sh --tudo     -> tudo
set -euo pipefail
[ "$(id -u)" = 0 ] || { echo "Rode com sudo."; exit 1; }
USUARIO="${SUDO_USER:-$USER}"

DEV=0; JOGOS=0
for a in "$@"; do
  case "$a" in
    --dev) DEV=1 ;; --jogos) JOGOS=1 ;; --tudo) DEV=1; JOGOS=1 ;;
    *) echo "Opção desconhecida: $a"; exit 1 ;;
  esac
done

# Snapshot antes (se o snapper estiver configurado)
command -v snapper >/dev/null && snapper -c root create -d "pre-rice" 2>/dev/null || true

echo "== Repositórios (COPR do Hyprland e do SwayNC) =="
dnf install -y dnf-plugins-core
dnf copr enable -y lionheartp/Hyprland
dnf copr enable -y erikreider/SwayNotificationCenter

echo "== Rice: Hyprland + barra + notificações + utilitários =="
dnf install -y \
  hyprland hyprlock hypridle hyprpolkitagent xdg-desktop-portal-hyprland \
  hyprshot hyprpicker hyprsunset mpvpaper nwg-look \
  waybar rofi SwayNotificationCenter wlogout cliphist grim slurp swappy \
  brightnessctl playerctl pavucontrol blueman \
  kitty fastfetch btop cava jq ffmpeg zenity \
  qt6ct kvantum papirus-icon-theme \
  fzf bat ripgrep

if [ "$DEV" = 1 ]; then
  echo "== Programação (Etapa 3) =="
  dnf install -y \
    java-25-openjdk-devel maven cmake sqlite \
    uv pipx gh lazygit git-delta \
    zoxide eza fd-find tealdeer direnv distrobox
fi

if [ "$JOGOS" = 1 ]; then
  echo "== Jogos (Etapa 4) =="
  echo "Steam precisa do RPM Fusion nonfree: https://rpmfusion.org/Configuration"
  dnf install -y gamemode mangohud gamescope
  usermod -aG gamemode "$USUARIO"
  echo "Usuário $USUARIO adicionado ao grupo gamemode (vale após sair e entrar na sessão)."
fi

echo "Starship não está nos repositórios do Fedora. Instale com:"
echo "  curl -sS https://starship.rs/install.sh | sh"
echo "OK. Agora rode, SEM sudo:  bash scripts/install.sh"
