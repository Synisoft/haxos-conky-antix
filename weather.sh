#!/bin/bash
# Change CITY to your city name or latitude,longitude coordinates (e.g., "London" or "12.97,77.59")
CITY="Bangalore"
data=$(curl -s --max-time 10 "https://wttr.in/${CITY}?format=%C|%t|%f|%h|%w|%S|%s")
if [ -z "$data" ]; then echo "weather offline"; exit 0; fi
IFS='|' read -r cond temp feels hum wind rise sunset <<< "$data"
echo "Temperature: $temp"
echo "Condition  : $cond"
echo "Feels Like : $feels"
echo "Humidity   : $hum"
echo "Wind       : $wind"
echo "Sunrise    : $rise"
echo "Sunset     : $sunset"
