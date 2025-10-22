#!/bin/bash

# Check number of monitors
MONITOR_COUNT=$(aerospace list-monitors | wc -l)

if [ "$MONITOR_COUNT" -gt 1 ]; then
    sketchybar --add item music center \
               --set music script="$PLUGIN_DIR/music.sh" \
               update_freq=1 \
               display="1" \
               --subscribe music media_change
fi 