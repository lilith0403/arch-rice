#!/bin/bash

# --- Configurações ---
STEAM_DIR="$HOME/.local/share/Steam/steamapps/workshop/content/431960"
MY_WALLPAPERS_DIR="$HOME/Imagens/Animated-Wallpapers"

# Cria a pasta de destino se não existir
mkdir -p "$MY_WALLPAPERS_DIR"

echo "🔍 Escaneando a pasta do Wallpaper Engine na Steam..."

# Contador de novos arquivos
count=0

# Procura vídeos dentro das subpastas numéricas
find "$STEAM_DIR" -type f \( -name "*.mp4" -o -name "*.webm" \) | while read file; do
    
    # Pega o ID da pasta pai (ex: 864362082)
    id=$(basename $(dirname "$file"))
    
    # Define o nome final do arquivo
    target_file="$MY_WALLPAPERS_DIR/${id}_wallpaper.mp4"
    
    # Só copia se o arquivo AINDA NÃO existir na sua pasta
    if [ ! -f "$target_file" ]; then
        echo "✨ Novo wallpaper encontrado! Copiando ID: $id"
        cp "$file" "$target_file"
        ((count++))
    fi
done

echo "✅ Pronto! Sincronização finalizada."
