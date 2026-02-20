#!/bin/bash

# Matamos cualquier proceso previo para evitar que se congele la barra
killall cava 2>/dev/null

# Usamos 'stdbuf' para asegurar que el flujo de datos no tenga retraso (lag)
stdbuf -oL cava -p ~/.config/waybar/cava_config | while read -r line; do
    echo "$line" | sed 's/0/_/g; s/1/▂/g; s/2/▃/g; s/3/▄/g; s/4/▅/g; s/5/▆/g; s/6/▇/g; s/7/█/g; s/8/█/g; s/9/█/g; s/\s//g' # Reemplaza los números por barras y elimina espacioso
done