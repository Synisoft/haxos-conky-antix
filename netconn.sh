#!/bin/bash
ss -tnH state established 2>/dev/null | awk 'BEGIN{i=0;o=0} {p=$5; if (p ~ /^(127\.|10\.|192\.168\.|\[?::1|\[?::ffff:127|\[?::ffff:192\.168)/) i++; else o++} END{printf "%d connections  %d in/locale  %d out/remote\n", i+o, i, o}'
