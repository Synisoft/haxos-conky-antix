#!/bin/bash
D="$HOME/.config/conky/haxos"
today=$(date +%-d)
body=$(cal | awk -v t="$today" '
NR==1 { print; next }
{
  line = $0; out = ""
  for (i = 0; i < length(line); i += 3) {
    cell = substr(line, i+1, 2)
    num = cell; gsub(/ /, "", num)
    if (num != "" && num == t) cell = "${color1}" sprintf("%2s", num) "${color}"
    out = out cell
    if (i+3 < length(line)) out = out " "
  }
  print out
}')
{
  sed '/^conky.text/,$d' "$D/calendar.conf"
  echo 'conky.text = [['
  echo '${color1}CALENDAR${color}'
  echo '${hr 1}'
  echo "$body"
  echo ']];'
} > "$D/calendar.conf.tmp" && mv "$D/calendar.conf.tmp" "$D/calendar.conf"
