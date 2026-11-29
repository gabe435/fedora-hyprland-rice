# 🌸 fedora-hyprland-rice

Ricing do **Fedora 44** com **Hyprland** (ao lado do GNOME) no tema **Catppuccin Mocha · Mauve**, feito num notebook simples (Lenovo IdeaPad Slim 3, i5-13420H, gráfico integrado Intel UHD, 8 GB RAM).
A ideia é ficar bonito **e leve**: no Hyprland o sistema usa ~2,9 GB de RAM, contra ~6 GB no GNOME.

![Desktop](screenshots/desktop.png)

| Central de Controle | Seletor de wallpaper (Super + W) |
|---|---|
| ![Central de Controle](screenshots/central-de-controle.png) | ![Seletor](screenshots/seletor-wallpaper.png) |

![Lançador](screenshots/lancador.png)

---

## ✨ O que tem

- **Hyprland 0.57** com configuração em **Lua** (`~/.config/hypr/conf/*.lua`), separada por assunto.
- **Animações**: janelas abrem/fecham com zoom estilo GNOME (*gnomed*), workspaces deslizam com um leve quique, borda com gradiente roxo/rosa/azul **girando**, brilho na janela ativa, blur de vidro em barra, menus e notificações.
- **Waybar** em "pílulas" separadas: gaveta de hardware (CPU, RAM, temperatura, disco), título da janela, música tocando, workspaces em pontos, volume/brilho/bateria/relógio com ícone colorido, contador de janelas minimizadas e indicador de Modo Jogo.
- **Central de Controle** (SwayNC): Wi-Fi, Bluetooth, luz noturna, mic mudo, redes, wallpaper, mixer, atalhos, sliders de volume/brilho, player de mídia e notificações.
- **OSD** de volume e brilho nas teclas Fn.
- **Seletor de wallpaper** com miniaturas (imagens **e vídeos**, via `mpvpaper`), troca com fade e botão "＋ Adicionar…".
- **Minimizar de verdade** (Super + M) e lista para restaurar (Super + Shift + M).
- **Modo Jogo** (Super + G): desliga efeitos para liberar a GPU integrada.
- Tela de bloqueio (**hyprlock**), menu de energia (**wlogout**), lançador e menus (**rofi**), histórico do clipboard, prints com editor.
- Mesmo tema em **GTK 3/4, libadwaita, Qt (Kvantum), cursor, ícones (Papirus com pastas roxas), GNOME Shell, kitty, starship, fastfetch, btop, cava, lazygit, git delta e VS Code**.

Todos os atalhos: **[ATALHOS.md](ATALHOS.md)** (ou **Super + F1** dentro do Hyprland).

---

## 🚀 Instalação rápida

> Testado no **Fedora 44 Workstation**. Faça backup antes; o `install.sh` move suas configs atuais para `~/.config-backup-<data>/`.

```bash
git clone https://github.com/gabe435/fedora-hyprland-rice.git
cd fedora-hyprland-rice

# 1. Pacotes (com sudo). Opções: --dev (programação), --jogos, --tudo
sudo bash scripts/pacotes.sh --tudo

# 2. Starship (prompt) não está nos repositórios do Fedora
curl -sS https://starship.rs/install.sh | sh

# 3. Configurações + temas (SEM sudo)
bash scripts/install.sh
```

Depois **saia da sessão** e escolha **Hyprland** na tela de login. O GNOME continua disponível.

### ⚠️ Ajuste para o seu hardware

| Arquivo | O que conferir |
|---|---|
| `hypr/conf/look.lua` | Monitor `eDP-1` com `scale = 1.25` (veja o seu com `hyprctl monitors`) |
| `hypr/conf/input.lua` | Teclado `br,us` (Super + Espaço troca) |
| `waybar/config.jsonc` | `intel_backlight`, `BAT0`/`ADP0` e sensor `coretemp` (veja `/sys/class/backlight`, `/sys/class/power_supply`) |
| `swaync/config.json` | `intel_backlight` no slider de brilho |
| `hypr/hypridle.conf`, `hypr/scripts/perfil.sh` | `ADP0` (carregador) |

### 📂 Pastas Catppuccin (opcional, com sudo)

As pastas roxas do Papirus vêm do [catppuccin/papirus-folders](https://github.com/catppuccin/papirus-folders):

```bash
git clone https://github.com/catppuccin/papirus-folders.git && cd papirus-folders
sudo cp -r src/* /usr/share/icons/Papirus
curl -LO https://raw.githubusercontent.com/PapirusDevelopmentTeam/papirus-folders/master/papirus-folders
chmod +x papirus-folders && ./papirus-folders -C cat-mocha-mauve --theme Papirus-Dark
```

---

## 📖 Passo a passo (como foi feito)

Cada etapa teve **backup antes** e um **snapshot do sistema** com o `snapper` (btrfs), para poder voltar atrás.

### Etapa 0 — Backup e snapshots
- Backup de dconf, `.bashrc`, configs do GTK/kitty/VS Code e listas de pacotes (`rpm -qa`, `flatpak list`).
- `snapper` com configs `root` e `home`; um snapshot `pre-<etapa>` antes de cada mudança com sudo.

### Etapa 1 — Limpeza
- Remoção do **Snap** (`dnf remove snapd` + sobras em `/var/lib/snapd`) e de serviços que não eram usados.
- Desativação de COPRs/repositórios parados.
- **zram** com `zstd` (`/etc/systemd/zram-generator.conf`: `zram-size = min(ram, 8192)`, `compression-algorithm = zstd`).

### Etapa 2 — Rice
**2a. Pacotes** — Hyprland e companhia do COPR [`lionheartp/Hyprland`](https://copr.fedorainfracloud.org/coprs/lionheartp/Hyprland/) (ver `scripts/pacotes.sh`).

**2b. Hyprland, barra e Central de Controle**
- `hyprland.lua` só carrega os módulos: `colors`, `look`, `input`, `binds`, `rules`, `autostart`, `gaming`.
- `colors.lua` define a paleta Catppuccin Mocha e um helper `rgba(hex, alpha)`.
- Waybar com módulos customizados (`custom/kbd`, `custom/minimized`, `custom/gamemode`) atualizados por sinal (`pkill -RTMIN+N waybar`).
- SwayNC: os botões chamam scripts (`toggle.sh`, `cc.sh`) porque o SwayNC **divide o comando por espaços** — `sh -c '...'` com aspas e `;` não funcionam direto no `config.json`.
- Dica de GTK3 na Waybar: para pílulas perfeitas use `border-radius` = **metade da altura** (15px aqui); `99px` deixa as pontas "quadradas".

**2c. Wallpaper** — `mpvpaper` para imagem ou vídeo (VA-API, pausa sozinho em tela cheia), seletor no `rofi` com miniaturas geradas pelo `ffmpeg`, e regra de camada `fade` para a troca suave.

**2d. Tema unificado** — [Catppuccin GTK](https://github.com/catppuccin/gtk) (inclui GNOME Shell e libadwaita via `~/.config/gtk-4.0`), [cursores](https://github.com/catppuccin/cursors) (com hyprcursor), [Kvantum](https://github.com/catppuccin/Kvantum) e [pastas do Papirus](https://github.com/catppuccin/papirus-folders).

**2e. Apps** — kitty (Mocha, rastro do cursor, abas em pílula), starship em pílulas, fastfetch em português, btop, cava, VS Code (`Catppuccin.catppuccin-vsc` + ícones). Spotify via Spicetify Marketplace e Firefox via [catppuccin/firefox](https://github.com/catppuccin/firefox).

### Etapa 3 — Programação
- Pacotes: JDK 25, maven, cmake, sqlite, **uv**, pipx, gh, **lazygit**, **git-delta**, **zoxide**, **eza**, fd, tealdeer, direnv, distrobox.
- `~/.bashrc.d/dev.sh`: `ls` com ícones, `z pasta`, fzf (Ctrl+R / Ctrl+T / Alt+C) em Catppuccin, `bat` no `cat`/`man`, `venv` (uv), `mysql-on`/`mysql-off` (MySQL deixa de iniciar no boot).
- Git: delta Catppuccin + aliases `git lg`, `git st`, `git undo`.

### Etapa 4 — Jogos
- **GameMode** (`~/.config/gamemode.ini`): na tomada, perfil de energia **Desempenho** durante o jogo; volta para **Equilibrado** ao sair (via D-Bus do power-profiles, sem senha). Usuário no grupo `gamemode`.
- **MangoHud** Catppuccin, escondido por padrão (**Shift + F12**).
- **Proton-GE** + ProtonUp-Qt.
- Hyprland (`conf/gaming.lua`): tearing permitido em `steam_app_*`, tela não bloqueia em tela cheia, pop-ups da Steam flutuando, e o **Modo Jogo** (arquivo de estado lido na carga da config + `hyprctl reload`).
- Steam → Opções de inicialização: `gamemoderun mangohud %command%`

### Etapa 5 — Hardware
- Este IdeaPad tem 8 GB soldados + **1 slot SO-DIMM DDR5 livre** (máx. 24 GB). Um pente de 16 GB ativa **dual-channel**, que ajuda muito a GPU integrada.

---

## 📁 Estrutura

```
config/        -> vai para ~/.config  (bashrc.d/dev.sh vai para ~/.bashrc.d/)
scripts/       -> pacotes.sh (sudo) e install.sh (usuário)
ATALHOS.md     -> todos os atalhos
screenshots/
```

## 🙏 Créditos
[Hyprland](https://hyprland.org) · [Catppuccin](https://catppuccin.com) · [Waybar](https://github.com/Alexays/Waybar) · [SwayNC](https://github.com/ErikReider/SwayNotificationCenter) · [rofi](https://github.com/davatorium/rofi) · [mpvpaper](https://github.com/GhostNaN/mpvpaper) · [Papirus](https://github.com/PapirusDevelopmentTeam/papirus-icon-theme) · [Nerd Fonts](https://www.nerdfonts.com)

Wallpapers não estão incluídos (pertencem aos seus autores).

## 🔗 Projetos relacionados

- [hyprland-rice](https://github.com/gabe435/hyprland-rice): a config atual do Hyprland, com desbloqueio facial no hyprlock.
- [assistente-chibi](https://github.com/gabe435/assistente-chibi): assistente de voz com mascote que roda neste rice (Super + A).

## 📄 Licença
[MIT](LICENSE)
