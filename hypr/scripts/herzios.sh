#!/bin/bash

MONITOR_NAME="eDP-1"
# Usamos solo la parte de la resolución y Hz para comparar
RATE_HIGH="1920x1080@144"
RATE_LOW="1920x1080@60"

# Corregido: Obtenemos el refresco actual (refreshRate)
CURRENT_HZ=$(hyprctl monitors -j | jq -r ".[] | select(.name == \"$MONITOR_NAME\") | .refreshRate" | cut -d'.' -f1)

# Verificamos si el cargador está conectado (1) o no (0)
BATTERY_STATUS=$(cat /sys/class/power_supply/ACAD/online)

if [ "$BATTERY_STATUS" -eq 0 ]; then
    # MODO BATERÍA: 60Hz y sin animaciones
    hyprctl keyword monitor "$MONITOR_NAME,1920x1080@60,auto,1"
    hyprctl keyword animations:enabled 0
    notify-send "Modo Ahorro" "Pantalla a 60Hz y animaciones desactivadas" -i battery-caution
else
    # MODO ENCHUFADO: 144Hz y animaciones activas
    hyprctl keyword monitor "$MONITOR_NAME,1920x1080@144,auto,1"
    hyprctl keyword animations:enabled 1
    notify-send "Modo Rendimiento" "Pantalla a 144Hz y animaciones activas" -i battery-full
fi