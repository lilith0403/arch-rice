#!/bin/bash


WALL_DIR="$HOME/Imagens/Wallpapers"


TRANSITION="wipe"

SELECTED_PATH=$(find "$WALL_DIR" -type f \( -name "*.jpg" -o -name "*.png" -o -name "*.jpeg" \) | wofi --dmenu -i)

if [ ! -z "$SELECTED_PATH" ]; then
    if [ -f "$SELECTED_PATH" ]; then
        swww img "$SELECTED_PATH" --transition-type $TRANSITION
    else
        notify-send "Wofi Wallpapers" "Erro: Arquivo '$SELECTED_PATH' não encontrado ou é inválido."
    fi
fi
