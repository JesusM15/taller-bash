#!/bin/bash

ARCHIVO=$1

# verificar si se paso un solo argumento.

ARGS=$#

if [[ ARGS -ne 1 ]]; then
    echo "Se espera un solo argumento."
    exit 1
fi

if [[ ! -d "borrar_seguro_basura" ]]; then
    mkdir "borrar_seguro_basura"
fi

if [[ -e $ARCHIVO ]]; then
    cp "$ARCHIVO" "borrar_seguro_basura/"

    rm "$ARCHIVO"
fi

