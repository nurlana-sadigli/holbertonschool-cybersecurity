#!/bin/bash
grep "$2" "$1" | grep -oP 'cmd=\K[A-Za-z0-9+/=]+' | base64 -d > "$3"
