#!/bin/bash
# Instala as configurações do rice no usuário atual (NÃO use sudo).
# Antes de copiar, tudo que já existir é movido para ~/.config-backup-<data>/
set -euo pipefail
[ "$(id -u)" != 0 ] || { echo "Não rode como root/sudo."; exit 1; }

REPO="$(cd "$(dirname "$0")/.." && pwd)"
CFG="$HOME/.config"
BK="$HOME/.config-backup-$(date +%Y%m%d-%H%M%S)"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
NOME="$(getent passwd "$USER" | cut -d: -f5 | cut -d, -f1 | awk '{print $1}')"; NOME="${NOME:-$USER}"

passo() { printf '\n\033[1;35m==> %s\033[0m\n' "$*"; }

passo "Backup das configs existentes em $BK"
mkdir -p "$BK"
for d in hypr waybar swaync rofi wlogout kitty fastfetch cava MangoHud lazygit qt6ct btop \
         gamemode.ini starship.toml gtk-3.0/settings.ini gtk-4.0/settings.ini Kvantum/kvantum.kvconfig; do
  if [ -e "$CFG/$d" ]; then mkdir -p "$BK/$(dirname "$d")"; cp -a "$CFG/$d" "$BK/$d"; fi
done
[ -e "$HOME/.bashrc.d/dev.sh" ] && cp -a "$HOME/.bashrc.d/dev.sh" "$BK/"

passo "Copiando configurações"
mkdir -p "$CFG" "$HOME/.bashrc.d" "$HOME/Pictures/Wallpapers" "$HOME/Pictures/Screenshots" "$HOME/Videos/Hidamari"
cp -a "$REPO"/config/. "$CFG"/
mv "$CFG/bashrc.d/dev.sh" "$HOME/.bashrc.d/dev.sh"; rmdir "$CFG/bashrc.d"
cp "$REPO/ATALHOS.md" "$HOME/Documents/Atalhos-Hyprland.md" 2>/dev/null || { mkdir -p "$HOME/Documents"; cp "$REPO/ATALHOS.md" "$HOME/Documents/Atalhos-Hyprland.md"; }
sed -i "s|__HOME__|$HOME|g" "$CFG/gamemode.ini"
sed -i "s|__NOME__|$NOME|g" "$CFG/swaync/config.json"
chmod +x "$CFG"/hypr/scripts/*.sh

passo "Fonte JetBrainsMono Nerd Font"
if ! fc-list | grep -qi "JetBrainsMono Nerd"; then
  curl -fsSL -o "$TMP/jb.tar.xz" https://github.com/ryanoasis/nerd-fonts/releases/download/v3.4.0/JetBrainsMono.tar.xz
  mkdir -p "$HOME/.local/share/fonts/JetBrainsMonoNerd"
  tar -xJf "$TMP/jb.tar.xz" -C "$HOME/.local/share/fonts/JetBrainsMonoNerd"
  fc-cache -f >/dev/null
fi

passo "Tema GTK, cursor e Kvantum Catppuccin Mocha (mauve)"
TH="catppuccin-mocha-mauve-standard+default"; CUR="catppuccin-mocha-mauve-cursors"
mkdir -p "$HOME/.themes" "$HOME/.icons" "$CFG/Kvantum" "$CFG/btop/themes" "$CFG/delta"
curl -fsSL -o "$TMP/gtk.zip" "https://github.com/catppuccin/gtk/releases/download/v1.0.3/$TH.zip"
unzip -qo "$TMP/gtk.zip" -d "$HOME/.themes"
curl -fsSL -o "$TMP/cur.zip" "https://github.com/catppuccin/cursors/releases/download/v2.0.0/$CUR.zip"
unzip -qo "$TMP/cur.zip" -d "$HOME/.icons"
curl -fsSL -o "$TMP/kv.tar.gz" https://github.com/catppuccin/Kvantum/archive/refs/heads/main.tar.gz
tar -xzf "$TMP/kv.tar.gz" -C "$TMP" && cp -a "$TMP"/Kvantum-main/themes/catppuccin-mocha-mauve "$CFG/Kvantum/"
curl -fsSL -o "$CFG/btop/themes/catppuccin_mocha.theme" https://raw.githubusercontent.com/catppuccin/btop/main/themes/catppuccin_mocha.theme
curl -fsSL -o "$CFG/delta/catppuccin.gitconfig" https://raw.githubusercontent.com/catppuccin/delta/main/catppuccin.gitconfig
# GTK4/libadwaita lê o tema de ~/.config/gtk-4.0
for f in assets gtk.css gtk-dark.css; do ln -sfn "$HOME/.themes/$TH/gtk-4.0/$f" "$CFG/gtk-4.0/$f"; done

passo "Aplicando tema (vale para GNOME e Hyprland)"
gsettings set org.gnome.desktop.interface gtk-theme "$TH"
gsettings set org.gnome.desktop.interface icon-theme Papirus-Dark
gsettings set org.gnome.desktop.interface cursor-theme "$CUR"
gsettings set org.gnome.desktop.interface color-scheme prefer-dark
gsettings set org.gnome.desktop.interface accent-color purple 2>/dev/null || true
dconf write /org/gnome/shell/extensions/user-theme/name "'$TH'" 2>/dev/null || true

passo "Git com delta (diffs coloridos)"
if command -v delta >/dev/null; then
  git config --global include.path "~/.config/delta/catppuccin.gitconfig"
  git config --global core.pager delta
  git config --global interactive.diffFilter "delta --color-only"
  git config --global delta.features catppuccin-mocha
  git config --global delta.navigate true
  git config --global delta.line-numbers true
  git config --global merge.conflictStyle zdiff3
  git config --global alias.st "status -sb"
  git config --global alias.lg "log --graph --pretty=format:'%C(magenta)%h%Creset %C(blue)%ad%Creset %s%C(yellow)%d%Creset %C(dim)(%an)%Creset' --date=short"
  git config --global alias.undo "reset --soft HEAD~1"
fi

passo "Ajustes no ~/.bashrc (starship e zoxide)"
grep -q 'starship init bash' "$HOME/.bashrc" || echo 'command -v starship >/dev/null && eval "$(starship init bash)"' >> "$HOME/.bashrc"
grep -q 'zoxide init bash'   "$HOME/.bashrc" || echo 'command -v zoxide >/dev/null && eval "$(zoxide init bash)"' >> "$HOME/.bashrc"
grep -q 'bashrc.d' "$HOME/.bashrc" || echo 'for rc in ~/.bashrc.d/*; do [ -f "$rc" ] && . "$rc"; done' >> "$HOME/.bashrc"

cat <<EOF

Pronto! Backup do que existia: $BK

Próximos passos:
  1. Coloque imagens em ~/Pictures/Wallpapers (e vídeos em ~/Videos/Hidamari).
  2. Saia da sessão e escolha "Hyprland" na tela de login.
  3. Super + F1 mostra todos os atalhos.
  4. (Opcional) Pastas roxas no Papirus: veja "Pastas Catppuccin" no README.
EOF
