#!/bin/bash

# Check if VPN is connected
VPN_STATUS=$(scutil --nc list | grep Connected)

if [ -n "$VPN_STATUS" ]; then
    VPN_NAME=$(echo "$VPN_STATUS" | awk -F'"' '{print $2}')
    ICON="􀙇"
    LABEL="$VPN_NAME"
else
    ICON="􀙈"
    LABEL="VPN"
fi

sketchybar --set $NAME icon="$ICON" label="$LABEL" 