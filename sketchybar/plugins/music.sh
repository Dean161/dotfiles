#!/bin/bash

NAME="music"
source "$HOME/.config/sketchybar/colors.sh"

if pgrep -x "Spotify" > /dev/null; then
    TRACK=$(osascript -e 'tell application "Spotify" to name of current track')
    ARTIST=$(osascript -e 'tell application "Spotify" to artist of current track')
    PLAYING=$(osascript -e 'tell application "Spotify" to player state')

    if [ "$PLAYING" = "playing" ]; then
        ICON="􀊖"
    else
        ICON="􀊘"
    fi

    LABEL="$TRACK - $ARTIST"
else
    ICON="􁝋"
    LABEL="No Music"
fi

echo "DEBUG: NAME='$NAME' ICON='$ICON' LABEL='$LABEL'"
sketchybar --set $NAME icon="$ICON" label="$LABEL" 