#!/bin/bash



if [[ $# -ne 2 ]]; then
    echo "Error se necesitan 2 argumentos."
    exit 1
fi

WORD=$1
FILENAME=$2

if [[ ! -e "$FILENAME"  ]]; then 
    echo "El archivo $FILENAME no existe."
    exit 1
fi


sed -i "/$WORD/d" "$FILENAME"

echo "Eliminadas todas las lineas que contienen: $WORD en $FILENAME"