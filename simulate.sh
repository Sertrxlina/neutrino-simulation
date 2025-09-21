#!/bin/bash

# Bucle para generar 1000 archivos
for i in $(seq -w 1 1000); do
  echo "timestamp=$(date)" > $i.txt     # guarda la hora
  echo "count=$((RANDOM % 11))" >> $i.txt  # guarda un número aleatorio (0 a 10)
done

# Concatenar todo en un solo archivo
cat *.txt > results.txt

# Archivo con información de la simulación
echo "Simulación terminada el $(date)" > performance.txt
