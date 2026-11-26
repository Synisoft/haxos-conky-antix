#!/bin/bash
IF=$(ls /sys/class/net | grep -E '^(wlan|wlp|wlo)' | head -1)
if [ -z "$IF" ]; then echo "Wi-Fi: no device found"; exit 0; fi
ip4=$(ip -4 -o addr show "$IF" 2>/dev/null | awk '{print $4}' | head -1)
carrier=$(cat /sys/class/net/$IF/carrier 2>/dev/null)
ssid=$(iw dev "$IF" link 2>/dev/null | awk -F': ' '/SSID/{print $2}')
[ -z "$ssid" ] && ssid=$(iwgetid -r "$IF" 2>/dev/null)
[ -z "$ssid" ] && ssid=$(iwconfig "$IF" 2>/dev/null | sed -n 's/.*ESSID:"\(.*\)".*/\1/p')
if [ -n "$ip4" ] && [ "$carrier" = "1" ]; then status="Connected"; else status="Disconnected"; fi
echo "$IF: $status - ${ssid:-no network}"
