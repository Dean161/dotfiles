#!/bin/bash

# Get the number of displays
MONITOR_COUNT=$(aerospace list-monitors | wc -l)

# Set display position based on monitor count
if [ "$MONITOR_COUNT" -eq 1 ]; then
    POSITION="right"
else
    POSITION="center"
fi

# Add the meetings item
sketchybar --add item meetings $POSITION \
    --set meetings \
    icon=$CALENDAR \
    icon.color=$WHITE \
    label.color=$WHITE \
    label.font="SF Pro:Semibold:15.0" \
    background.color=$ITEM_BG_COLOR \
    background.corner_radius=5 \
    background.height=24 \
    icon.padding_left=10 \
    icon.padding_right=4 \
    label.padding_left=4 \
    label.padding_right=10 \
    script="$CONFIG_DIR/plugins/meetings.sh" \
    click_script="open -a 'Microsoft Teams'" \
    update_freq=300 \
    display=1 \
    label="Loading..."

# Subscribe to calendar events
sketchybar --subscribe meetings calendar_update 