#!/bin/bash
# Script apenas para troca manual via Wofi

DIR="$HOME/Imagens/Animated-Wallpapers"

# 1. Abre o menu para escolher
SELECTED=$(ls "$DIR" | wofi --dmenu --prompt "Wallpaper Animado" --height 400 --width 600)

if [ -n "$SELECTED" ]; then
    FILE="$DIR/$SELECTED"

    # 2. LIMPEZA TOTAL: Mata qualquer mpvpaper que esteja rodando antes de abrir o novo
    killall -q mpvpaper
    
    # Pausa minúscula para o sistema processar a morte do anterior
    sleep 0.5

    # 3. Inicia o novo wallpaper escolhido (com aceleração de hardware)
    mpvpaper -o "no-audio --loop --hwdec=auto" "*" "$FILE" &
    
    notify-send "Wallpaper Definido" "$SELECTED"
fi
