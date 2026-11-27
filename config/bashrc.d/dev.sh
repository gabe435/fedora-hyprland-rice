# ~/.bashrc.d/dev.sh — atalhos de terminal (Etapa 3b). Carregado pelo ~/.bashrc.

# ── ls com ícones (eza) ──────────────────────────────────────────
alias ls='eza --icons=auto --group-directories-first'
alias ll='eza -l --icons=auto --group-directories-first --git --time-style=relative'
alias la='eza -la --icons=auto --group-directories-first --git --time-style=relative'
alias tree='eza --tree --icons=auto --level=3 --git-ignore'

# ── cat colorido (bat) e man pages coloridas ─────────────────────
export BAT_THEME="Catppuccin Mocha"
alias cat='bat --paging=never --style=plain'
export MANPAGER="sh -c 'col -bx | bat -l man -p'"
export MANROFFOPT="-c"

# ── fzf: Ctrl+R histórico · Ctrl+T arquivos · Alt+C pastas ──────
export FZF_DEFAULT_COMMAND='fd --type f --hidden --exclude .git'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND='fd --type d --hidden --exclude .git'
export FZF_DEFAULT_OPTS=" \
  --height=45% --layout=reverse --border=rounded --info=inline \
  --color=bg+:#313244,bg:-1,spinner:#f5e0dc,hl:#f38ba8 \
  --color=fg:#cdd6f4,header:#f38ba8,info:#cba6f7,pointer:#f5e0dc \
  --color=marker:#b4befe,fg+:#cdd6f4,prompt:#cba6f7,hl+:#f38ba8 \
  --color=selected-bg:#45475a,border:#6c7086,label:#cdd6f4"
export FZF_CTRL_T_OPTS="--preview 'bat --color=always --style=numbers --line-range=:200 {}'"
export FZF_ALT_C_OPTS="--preview 'eza --tree --icons=always --level=2 --color=always {}'"
[ -f /usr/share/fzf/shell/key-bindings.bash ] && . /usr/share/fzf/shell/key-bindings.bash

# ── Histórico maior e compartilhado entre terminais ─────────────
HISTSIZE=50000
HISTFILESIZE=100000
HISTCONTROL=ignoreboth:erasedups
shopt -s histappend

# ── Atalhos de desenvolvimento ──────────────────────────────────
alias lg='lazygit'
alias g='git'
alias py='python3'
# venv: cria (se não existir) e ativa o .venv da pasta atual (usa uv, bem rápido)
venv() { [ -d .venv ] || uv venv .venv; . .venv/bin/activate; }

# ── MySQL sob demanda ────────────────────────────────────────────
mysql-on()  { sudo systemctl start mysqld && echo "MySQL ligado  (desligue com: mysql-off)"; }
mysql-off() { sudo systemctl stop mysqld  && echo "MySQL desligado"; }
mysql-status() { systemctl is-active mysqld; }

# ── direnv: ativa .envrc ao entrar na pasta do projeto ───────────
command -v direnv >/dev/null && eval "$(direnv hook bash)"
