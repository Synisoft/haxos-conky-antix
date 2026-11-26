#!/bin/bash
LOG=/var/log/dpkg.log
[ -r "$LOG" ] || { echo "dpkg log not readable"; exit 0; }
grep ' install ' "$LOG" | tac | awk '
{
  pkg = $4; sub(/:.*/, "", pkg)
  print substr($1,6) "|" pkg "|" $6
}' | while IFS='|' read -r d pkg ver; do
  st=$(dpkg-query -W -f='${db:Status-Status}' "$pkg" 2>/dev/null)
  [ "$st" = "installed" ] || continue
  printf "%s %-24.24s %s\n" "$pkg"
done | head -n 53
