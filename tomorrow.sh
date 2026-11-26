#!/bin/bash
# Change latitude, longitude, and timezone to match your location
json=$(curl -s --max-time 10 "https://api.open-meteo.com/v1/forecast?latitude=12.97&longitude=77.59&daily=temperature_2m_max,temperature_2m_min&timezone=Asia%2FKolkata&forecast_days=2")
max=$(echo "$json" | grep -oP '"temperature_2m_max":\[\K[^\]]+' | cut -d, -f2)
min=$(echo "$json" | grep -oP '"temperature_2m_min":\[\K[^\]]+' | cut -d, -f2)
if [ -z "$max" ]; then echo "offline"; exit 0; fi
echo "High ${max%.*} °C   Low ${min%.*} °C"
