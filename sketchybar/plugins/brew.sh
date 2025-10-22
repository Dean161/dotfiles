#!/bin/bash

source "$HOME/.config/sketchybar/colors.sh"

# Get the count of outdated casks first
TMPFILE=$(mktemp)
brew cu -a --no-brew-update > "$TMPFILE" 2>&1
OUTDATED_CASK_COUNT=$(grep -o "Do you want to upgrade [0-9]* apps" "$TMPFILE" | grep -o "[0-9]*" | tr -d ' ')
rm "$TMPFILE"

# Default to 0 if no outdated casks found
OUTDATED_CASK_COUNT=${OUTDATED_CASK_COUNT:-0}

# Get regular brew outdated count
COUNT=$(brew outdated | wc -l | tr -d ' ')

FINAL_COUNT=$((COUNT + OUTDATED_CASK_COUNT))

COLOR=$RED

case "$FINAL_COUNT" in
  [3-5][0-9]) COLOR=$ORANGE
  ;;
  [1-2][0-9]) COLOR=$YELLOW
  ;;
  [1-9]) COLOR=$WHITE
  ;;
  0) COLOR=$GREEN
     FINAL_COUNT=􀆅
  ;;
esac

sketchybar --set $NAME label="$FINAL_COUNT" icon.color=$COLOR