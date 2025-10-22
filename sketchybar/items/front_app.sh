#!/bin/sh

front_app=(
  background.color=$ACCENT_COLOR
  icon.color=$BAR_COLOR
  icon.font="sketchybar-app-font:Regular:16.0"
  label.color=$BAR_COLOR
  icon.background.drawing=on
  display=active
  script="$PLUGIN_DIR/front_app.sh"
  click_script="open -a 'Mission Control'"
)

sketchybar --add item front_app left         \
           --set front_app "${front_app[@]}" \
           --subscribe front_app front_app_switched
