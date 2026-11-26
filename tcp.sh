#!/bin/bash
ss -tnH state established 2>/dev/null | head -6 | awk '{printf "ESTAB  %-24s -> %s\n", $4, $5}'
