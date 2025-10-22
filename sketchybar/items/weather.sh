#!/bin/bash

# Check number of monitors
MONITOR_COUNT=$(aerospace list-monitors | wc -l)

if [ "$MONITOR_COUNT" -gt 1 ]; then
    sketchybar --add item weather center \
               --set weather script="$PLUGIN_DIR/weather.sh" \
               update_freq=300 \
               display="1"
fi 