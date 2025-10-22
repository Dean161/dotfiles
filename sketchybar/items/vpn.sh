#!/bin/bash

# Get the number of displays
MONITOR_COUNT=$(aerospace list-monitors | wc -l)

# Only show on display 1
if [ "$MONITOR_COUNT" -gt 1 ]; then
    sketchybar --add item vpn right \
               --set vpn script="$PLUGIN_DIR/vpn.sh" \
               update_freq=5 
fi