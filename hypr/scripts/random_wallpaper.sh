#!/bin/bash
DIR="$HOME/Imagens/Animated-Wallpapers"

while true; do
    # 1. Garante que NÃO existe nenhum mpvpaper rodando antes de começar
    # O comando 2>/dev/null esconde erro se não tiver nada pra matar
    killall -q mpvpaper
    
    # Pequena pausa para garantir que o kernel liberou os recursos
    sleep 0.5

    # 2. Pega arquivo aleatório
    RANDOM_FILE=$(find "$DIR" -name "*.mp4" | shuf -n 1)

    # 3. Inicia o novo wallpaper (sem salvar PID, não precisamos dele)
    # Adicionei --hwdec=auto para garantir que use a GPU e poupe sua CPU
    mpvpaper -o "no-audio --loop --hwdec=auto" "*" "$RANDOM_FILE" &

    # 4. Espera 30 minutos
    sleep 1800
done
