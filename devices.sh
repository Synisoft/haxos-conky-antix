#!/bin/bash
usb=$(lsusb 2>/dev/null | grep -vi "root hub" | sed -E 's/^Bus [0-9]+ Device [0-9]+: ID [0-9a-f:]+ //')
if [ -n "$usb" ]; then echo "$usb" | head -6 | cut -c1-40; else echo "none found"; fi
