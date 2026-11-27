# Atalhos do Hyprland

`Super` = tecla Windows. Dentro do Hyprland, **Super + F1** mostra esta lista na tela (com busca).
Configuração dos atalhos: `~/.config/hypr/conf/binds.lua`

## Apps
| Atalho | Ação |
|---|---|
| `Super + Enter` | Terminal (kitty) |
| `Super + D` | Lançador de apps (rofi) |
| `Super + E` | Arquivos (Nautilus) |
| `Super + B` | Firefox |

## Janelas
| Atalho | Ação |
|---|---|
| `Super + Q` | Fechar janela |
| `Super + M` | Minimizar janela |
| `Super + Shift + M` | Restaurar janela minimizada (lista) |
| `Super + F` | Tela cheia |
| `Super + V` | Janela flutuante (liga/desliga) |
| `Super + P` | Pseudo-tile (mantém o tamanho da janela) |
| `Super + J` | Alternar divisão horizontal/vertical |
| `Super + setas` | Mover foco |
| `Super + Shift + setas` | Mover janela |
| `Super + arrastar (botão esquerdo)` | Mover janela com o mouse |
| `Super + arrastar (botão direito)` | Redimensionar com o mouse |

## Workspaces
| Atalho | Ação |
|---|---|
| `Super + 1…0` | Ir para o workspace 1–10 |
| `Super + Shift + 1…0` | Mandar janela para o workspace |
| `Super + rolar o mouse` | Workspace anterior/próximo |
| `3 dedos no touchpad (horizontal)` | Trocar de workspace |
| `Super + S` | Mostrar/esconder scratchpad |
| `Super + Shift + S` | Mandar janela para o scratchpad |

## Sistema
| Atalho | Ação |
|---|---|
| `Super + Shift + V` | Histórico do clipboard |
| `Super + N` | Central de notificações |
| `Super + L` | Bloquear tela |
| `Super + Esc` | Menu de energia (desligar, reiniciar, sair…) |
| `Super + Espaço` | Trocar teclado br ↔ us |
| `Super + W` | Trocar papel de parede (grade com miniaturas) |
| `Super + G` | Modo Jogo: desliga efeitos para mais FPS (ícone 󰊴 laranja na barra) |
| `Super + Shift + C` | Conta-gotas (copia a cor) |
| `Super + Shift + R` | Recarregar configuração |
| `Super + F1` | Mostrar esta lista |
| `Print` | Print de área (abre no editor swappy) |
| `Shift + Print` | Print da tela inteira (~/Pictures/Screenshots) |
| `Teclas Fn` | Volume, brilho, play/pause |

## Barra (waybar)
| Atalho | Ação |
|---|---|
| `Ícone do Fedora` | Apps · clique direito: esta lista |
| `Ícone de chip (esquerda)` | Passe o mouse: CPU, RAM, temperatura, disco (clique: btop) |
| `Pílulas do centro` | Workspaces (role o mouse para trocar) |
| `Volume / Brilho` | Clique: Central de Controle · roda do mouse: ajustar |
| `Volume (clique do meio)` | Mudo · clique direito: mixer |
| `Wi-Fi` | Clique: menu de redes · direito: configurações avançadas |
| `Bluetooth` | Clique: Central · direito: gerenciador Bluetooth |
| `Xícara ☕` | Tela sempre ligada (não bloqueia nem apaga) |
| `BR/US` | Trocar teclado |
| `Relógio` | Clique: data · passe o mouse: calendário (role para mudar o mês) |
| `Engrenagem` | Central de Controle (ponto vermelho = notificação) |
| `⏻` | Menu de energia |
| `󰖰 número (direita)` | Janelas minimizadas · clique para restaurar (só aparece se houver) |

## Tempo ocioso
| Tempo | O que acontece |
|---|---|
| `4 min` | Tela escurece |
| `5 min` | Bloqueia |
| `6 min` | Desliga a tela |
| `15 min` | Suspende (só na bateria) |

## Papel de parede
| Onde | O que fazer |
|---|---|
| `Super + W` ou Central → Wallpaper | Escolher (setas/mouse + Enter, digite para buscar) |
| `＋ Adicionar…` (1º cartão do Super + W) | Escolher arquivos; imagens vão para ~/Pictures/Wallpapers, vídeos para ~/Videos/Hidamari |
| `~/.local/share/backgrounds` e `~/Pictures/Wallpapers` | Coloque imagens novas aqui |
| `~/Videos/Hidamari` | Coloque vídeos aqui (aparecem com 󰕧; servem também ao Hidamari no GNOME) |

## Terminal (programação)
| Comando / tecla | O que faz |
|---|---|
| `z nome` | Pula para uma pasta já visitada (ex.: `z inova`) · `zi` escolhe numa lista |
| `Ctrl + R` | Buscar no histórico de comandos |
| `Ctrl + T` | Buscar arquivo (com prévia) e colar o caminho |
| `Alt + C` | Buscar pasta e entrar nela |
| `ls` / `ll` / `la` / `tree` | Listar com ícones · detalhado com git · com ocultos · em árvore |
| `cat arquivo` | Mostra com cores (bat) |
| `tldr comando` | Exemplos práticos de um comando (ex.: `tldr tar`) |
| `venv` | Cria (se preciso) e ativa o `.venv` da pasta (Python, via uv) |
| `lg` | lazygit — git visual no terminal |
| `git st` / `git lg` / `git last` / `git undo` | Status curto · histórico em grafo · último commit · desfaz o último commit (mantém as mudanças) |
| `mysql-on` / `mysql-off` / `mysql-status` | Liga / desliga / mostra o MySQL |

## Jogos
| O quê | Como |
|---|---|
| `Super + G` | Modo Jogo liga/desliga (clicar no 󰊴 da barra também desliga) |
| `Shift + F12` (dentro do jogo) | Mostra/esconde o MangoHud (FPS, CPU, GPU, temperatura, RAM, bateria) |
| `Shift + F11` (dentro do jogo) | Muda o MangoHud de canto |
| Opções de inicialização (Steam) | `gamemoderun mangohud %command%` |
| Heroic | Configurações do jogo → ativar "Feral GameMode" e "MangoHud" |
| Proton-GE | Steam → Propriedades do jogo → Compatibilidade → GE-Proton |
| ProtonUp-Qt | Atualiza o Proton-GE (menu de apps) |
| GameMode na tomada | Perfil de energia vai para Desempenho durante o jogo; na bateria, fica Equilibrado |
