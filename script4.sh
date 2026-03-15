#!/bin/bash


if [[ $# -ne 1 ]]; then
    echo "Se espera llamar en formato: ./script4.sh [archivo]"
    exit 1
fi

ARCHIVO=$1

if [[ ! -e "$ARCHIVO" ]]; then
    echo "Error: El archivo no existe."
    exit 1
fi

cat "$ARCHIVO" | tr '[:upper:]' '[:lower:]' | tr -d '[:punct:]' | \
awk '{
    for (i = 1; i <= NF; i++){
        conteo[$i]++
    }
}
END {
    for (palabra in conteo){
        print palabra ": " conteo[palabra]
    }
}
'