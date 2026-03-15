#!/bin/bash

echo "Introduce una contrasena: "
read PASSWORD

LONGFLAG=0
NUMEROS=0
MAYUS=0
MINUS=0


LONGITUD=${#PASSWORD}
if [[ $LONGITUD -ge 8 ]]; then
    LONGFLAG=1
fi

if echo "$PASSWORD" | grep -q "[0-9]"; then 
    NUMEROS=1
fi

if echo "$PASSWORD" | grep -q "[A-Z]"; then
    MAYUS=1
fi

if echo "$PASSWORD" | grep -q "[a-z]"; then
    MINUS=1
fi

if [[ $LONGFLAG -eq 0 ]]; then
echo "Error la contrasena debe tener al menos 8 caracteres"
fi

if [[ $NUMEROS -eq 0 ]]; then

echo "La contrasena debe tener al menos un numero"
fi

if [[  $MINUS -eq 0 && $MAYUS -eq 0 ]]; then
    echo "Error debe contener al menos una letra."
fi

if [[ $MINUS -eq 0 ]]; then
    echo "Falta al menos una letra minuscula"
fi

if [[ $MAYUS -eq 0 ]]; then 
    echo "Falta al menos una letra mayuscula"
fi

if [[ $MAYUS -eq 1 && $MINUS -eq 1 && $NUMEROS -eq 1 && $LONGFLAG -eq 1 ]]; then
    echo "Contrasena segura"
fi