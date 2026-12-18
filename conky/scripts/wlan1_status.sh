#!/bin/bash
MODE=$(iwconfig wlan1 2>/dev/null | grep -o "Mode:[A-Za-z-]*" | cut -d: -f2)
if [ "$MODE" = "Master" ]; then
    SSID=$(nmcli -g 802-11-wireless.ssid connection show Hotspot 2>/dev/null)
    LEASES="/var/lib/NetworkManager/dnsmasq-wlan1.leases"
    CLIENTS=0
    [ -f "$LEASES" ] && CLIENTS=$(wc -l < "$LEASES")
    echo "AP broadcasting: ${SSID:-unknown}"
    echo "Clients connected: $CLIENTS"
else
    ESSID=$(iwconfig wlan1 2>/dev/null | grep -o 'ESSID:"[^"]*"' | cut -d'"' -f2)
    echo "Connected to: ${ESSID:-none}"
fi
