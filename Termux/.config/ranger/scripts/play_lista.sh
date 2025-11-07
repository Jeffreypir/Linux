#!/bin/bash
# Verifica se o arquivo lista.txt existe no diretório atual
if [ -f "lista.txt" ]; then
    mpv --profile=rock --playlist="lista.txt"
else
    echo "Arquivo lista.txt não encontrado!"
fi
