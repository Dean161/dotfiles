#!/bin/bash

# Function to get upcoming meetings
get_upcoming_meetings() {
    # Check if icalBuddy is installed
    if ! command -v icalBuddy &> /dev/null; then
        echo "icalBuddy not found"
        return
    fi

    # Get the next meeting from calendar with URL
    next_meeting=$(icalBuddy -n -ea -nc -b "📅 " -ic "Calendar" eventsToday+1 | \
    awk '
      /^📅 / && !title { title = substr($0, 5) }
      /at [0-9][0-9]*:[0-9][0-9]*/ && !time {
        at_pos = index($0, "at ")
        if (at_pos > 0) {
          time_str = substr($0, at_pos + 3)
          split(time_str, parts, " ")
          time = parts[1]
        }
      }
      END { if (title && time) print time " - " title; else print "No upcoming meetings" }
    ')

    # Extract the first Teams meeting URL from the event details
    meeting_url=$(icalBuddy -n -ea -nc -b "📅 " -ic "Calendar" eventsToday+1 | grep -m 1 -o 'https://teams.microsoft.com[^ >"'']*')

    if [ "$next_meeting" = "No upcoming meetings" ]; then
        echo "$next_meeting"
        sketchybar --set meetings click_script="open -a 'Microsoft Teams'"
    else
        echo "$next_meeting"
        if [ -n "$meeting_url" ]; then
            sketchybar --set meetings click_script="open '$meeting_url'"
        else
            sketchybar --set meetings click_script="open -a 'Microsoft Teams'"
        fi
    fi
}

# Update the meetings item
sketchybar --set meetings label="$(get_upcoming_meetings)" 