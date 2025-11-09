#!/bin/bash
set -e

# Caminhos temporários
BLANK_WS=10

CURRENT_WS=$(hyprctl activeworkspace -j | jq -r '.id')

hyprctl dispatch workspace $BLANK_WS

IMG="/tmp/lockscreen.png"
BLURRED_IMG="/tmp/lockscreen_blurred.png"

sleep 0.5
 
# 1. Tira um screenshot da tela atual
grimblast save screen "$IMG"

# 2. Aplica o blur "aesthetic" (Gaussiano 0x15, o blur bonito)
magick "$IMG" -blur 0x15 "$BLURRED_IMG"

# 3. Trava a tela com a imagem desfocada e as cores Catppuccin
swaylock -C ~/.config/swaylock/config -i "$BLURRED_IMG"

# 4. Limpa os arquivos temporários DEPOIS que você destravar
rm "$IMG" "$BLURRED_IMG"
