#!/bin/bash
# Serves ONLY this folder on your local network. Press Ctrl+C to stop.
cd "$(dirname "$(readlink -f "$0")")"
IP=$(ip route get 1.1.1.1 2>/dev/null | grep -oP 'src \K\S+'); [ -z "$IP" ] && IP=$(hostname -i | awk '{print $1}')
echo; echo "  On this laptop:  http://localhost:8080"; echo "  On your phone (same Wi-Fi or hotspot):  http://$IP:8080"; echo "  Press Ctrl+C to stop."; echo
exec python3 -m http.server 8080
