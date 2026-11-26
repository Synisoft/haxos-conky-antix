#!/bin/bash
if ! command -v speedtest-cli >/dev/null; then echo "install speedtest-cli"; exit 0; fi
timeout 90 speedtest-cli --simple 2>/dev/null || echo "speedtest failed"
