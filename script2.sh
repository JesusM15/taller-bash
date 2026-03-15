#!/bin/bash

ARGS=$#

if [[ $ARGS -lt 2 ]]; then
    echo "Se necesitan al menos 2 argumentos"
    exit 1
fi

RESULT=1

for num in "$@"; do
    RESULT=$(($RESULT * $num))
done

echo "Total del producto: $RESULT"