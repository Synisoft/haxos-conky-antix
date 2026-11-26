#!/bin/bash
curl -s --max-time 10 https://feeds.bbci.co.uk/news/rss.xml \
  | grep -oP '<title>(?:<!\[CDATA\[)?\K[^\]<]+' \
  | tail -n +2 | grep -vi '^BBC News' | sed -n '1,15p' \
  | awk '{printf "%2d %s\n", NR, $0}' > /tmp/haxos-news.txt
if [ -s /tmp/haxos-news.txt ]; then cat /tmp/haxos-news.txt; else echo "headlines offline"; fi
