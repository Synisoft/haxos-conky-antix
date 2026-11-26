#!/bin/bash
pkill -x conky
sleep 1
D="$HOME/.config/conky/haxos"
for f in clock forecast tcp calendar todo headlines devices packages right; do
    conky -c "$D/$f.conf" &
done
