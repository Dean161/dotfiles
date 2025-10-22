#!/bin/bash

# Get the number of displays
MONITOR_COUNT=$(aerospace list-monitors | wc -l)

# Only show on display 1
if [ "$MONITOR_COUNT" -gt 1 ]; then
    sketchybar --add item cpu right \
               --set cpu  update_freq=2 \
                          icon=􀧓  \
                          display=1 \
                          script="$PLUGIN_DIR/cpu.sh"
fi