#!/bin/bash
pkill -f "haxos/wifi-watch.sh"
D="$HOME/.config/conky/haxos"
"$D/gen-cal.sh"
"$D/restart-conky.sh"
nohup "$D/wifi-watch.sh" >/dev/null 2>&1 &
