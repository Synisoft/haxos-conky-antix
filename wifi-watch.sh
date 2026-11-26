#!/bin/bash
D="$HOME/.config/conky/haxos"
prev=""
while true; do
  IF=$(ls /sys/class/net | grep -E '^(wlan|wlp|wlo)' | head -1)
  cur="down"
  if [ -n "$IF" ] && [ "$(cat /sys/class/net/$IF/carrier 2>/dev/null)" = "1" ] \
     && ip -4 -o addr show "$IF" 2>/dev/null | grep -q inet; then
    cur="up"
  fi
  if [ "$prev" = "down" ] && [ "$cur" = "up" ]; then
    sleep 5
    "$D/restart-conky.sh"
  fi
  prev="$cur"
  sleep 5
done
