#!/bin/bash

export LANG=en_US.UTF-8
source "$HOME/.config/sketchybar/colors.sh"

NAME="weather"

# Get weather data using wttr.in (condition and temperature)
WEATHER_DATA=$(curl -s "wttr.in/Mönchengladbach?format=%C+%t")
echo "RAW WEATHER_DATA: '$WEATHER_DATA'"

if [ -z "$WEATHER_DATA" ]; then
    ICON="􀆮"
    LABEL="No Data"
    COLOR=$RED
else
    # Parse condition and temperature
    CONDITION=$(echo "$WEATHER_DATA" | awk '{print $1}')
    TEMP=$(echo "$WEATHER_DATA" | grep -oE '[+-]?[0-9]+')
    
    # Set icon based on condition
    case "$CONDITION" in
      "Clear"|"Sunny") ICON="􀆮" ;;      # Sun
      "Partly"|"Cloudy") ICON="􀇂" ;;   # Cloud
      "Rain"|"Showers") ICON="􀇈" ;;    # Rain
      "Snow") ICON="􀇖" ;;              # Snow
      *) ICON="􀆮" ;;                    # Default to sun
    esac
    
    LABEL="${TEMP}°C"
    COLOR=$WHITE
fi

echo "DEBUG: icon='$ICON' label='$LABEL' icon.color='$COLOR' NAME='$NAME'"
sketchybar --set $NAME icon="$ICON" label="$LABEL" icon.color="$COLOR"