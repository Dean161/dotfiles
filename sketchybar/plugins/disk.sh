#!/bin/bash

source "$HOME/.config/sketchybar/colors.sh"

# Get disk usage for the root volume
DISK_USAGE=$(df -h / | tail -n 1 | awk '{print $5}' | sed 's/%//')

ICON="􀥾"
# Set color based on usage
if [ "$DISK_USAGE" -ge 80 ]; then
    COLOR=$RED
elif [ "$DISK_USAGE" -ge 60 ]; then
    COLOR=$YELLOW
elif [ "$DISK_USAGE" -ge 40 ]; then
    COLOR=$YELLOW
elif [ "$DISK_USAGE" -ge 20 ]; then
    COLOR=$GREEN
else
    COLOR=$GREEN
fi

sketchybar --set $NAME icon="$ICON" label="$DISK_USAGE%" icon.color="$COLOR" 