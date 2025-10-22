#!/bin/bash

source "$HOME/.config/sketchybar/colors.sh"

# Get memory usage using ps
RAM_PERCENT=$(ps -A -o %mem | awk '{s+=$1} END {print int(s)}')

ICON="􀧖"
# Set icon and color based on usage
if [ "$RAM_PERCENT" -ge 80 ]; then
    COLOR=$RED  # Red
elif [ "$RAM_PERCENT" -ge 60 ]; then
    COLOR=$YELLOW  # Yellow
elif [ "$RAM_PERCENT" -ge 40 ]; then
    COLOR=$YELLOW  # Yellow
elif [ "$RAM_PERCENT" -ge 20 ]; then
    COLOR=$GREEN  # Green
else
    COLOR=$GREEN  # Green
fi

sketchybar --set $NAME icon="$ICON" label="$RAM_PERCENT%" icon.color="$COLOR"