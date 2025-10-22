#!/bin/bash

# Get the number of displays
MONITOR_COUNT=$(aerospace list-monitors | wc -l)

# Only show on display 1
if [ "$MONITOR_COUNT" -gt 1 ]; then
    ram=(
        icon="􀧖"
        update_freq=2
        display=1
        script="$PLUGIN_DIR/ram.sh"
    )

    sketchybar --add item ram right \
               --set ram "${ram[@]}"
fi