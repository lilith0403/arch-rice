#!/bin/bash

# Pasta de Wallpapers
WALL_DIR="$HOME/Imagens/Wallpapers"

# Efeito de Transição (ex: wipe, fade, grow, any)
TRANSITION="wipe"

# Seleciona um wallpaper com Wofi
# (Ele vai mostrar o nome do arquivo, sem o caminho)
SELECTED=$(find "$WALL_DIR" -type f \( -name "*.jpg" -o -name "*.png" -o -name "*.jpeg" \) | xargs -n 1 basename | wofi --dmenu -i)

# Se o usuário selecionou algo (não apertou ESC)
if [ ! -z "$SELECTED" ]; then
    # Define o novo wallpaper com transição
    swww img "$WALL_DIR/$SELECTED" --transition-type $TRANSITION
fi
