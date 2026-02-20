#!/bin/bash

# Mata cualquier sesión activa de hyprsunset
killall -q hyprsunset

# Obtiene la hora actual (formato 24h)
current_hour=$(date +%H)

# Define rangos de temperatura (menor = más cálido/amarillo)
# Noche (18:00 - 06:00) -> 4500K
# Día (06:00 - 18:00) -> 6500K

if [ "$current_hour" -ge 18 ] || [ "$current_hour" -le 8 ]; then
    # Modo noche
    hyprsunset -t 3500
else
    # Modo día
    hyprsunset -t 6500
fi
