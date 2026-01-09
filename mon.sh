#!/bin/bash

INTERVAL=5
LAST_IP=""
LAST_STATE=""

ICON_RED="network-error"
ICON_GREEN="network-vpn"
ICON_YELLOW="network-transmit"

TRAY_PID=""

create_tray() {
    yad --notification \
        --image="$1" \
        --text="$2" \
        --command="yad --info --title='IP Status' --text='$3' --width=300" \
        --no-middle &
    TRAY_PID=$!
}

while true; do
    DATA=$(curl -s "http://ip-api.com/json/?fields=status,query,country,city,proxy,hosting")

    STATUS=$(echo "$DATA" | jq -r '.status')
    [ "$STATUS" != "success" ] && sleep $INTERVAL && continue

    IP=$(echo "$DATA" | jq -r '.query')
    CITY=$(echo "$DATA" | jq -r '.city')
    COUNTRY=$(echo "$DATA" | jq -r '.country')
    PROXY=$(echo "$DATA" | jq -r '.proxy')
    HOSTING=$(echo "$DATA" | jq -r '.hosting')
    TIME=$(date "+%H:%M:%S")

    if [ "$IP" != "$LAST_IP" ] && [ -n "$LAST_IP" ]; then
        STATE="IP CHANGED"
        ICON="$ICON_YELLOW"
    elif [ "$PROXY" = "true" ] || [ "$HOSTING" = "true" ]; then
        STATE="PROXY / VPN"
        ICON="$ICON_GREEN"
    else
        STATE="DIRECT ISP"
        ICON="$ICON_RED"
    fi

    TEXT="$STATE
IP: $IP
$CITY, $COUNTRY
Updated: $TIME"

    # Only update tray if state or IP changed
    if [ "$STATE" != "$LAST_STATE" ] || [ "$IP" != "$LAST_IP" ]; then
        [ -n "$TRAY_PID" ] && kill "$TRAY_PID" 2>/dev/null
        create_tray "$ICON" "$STATE" "$TEXT"
        LAST_STATE="$STATE"
    fi

    LAST_IP="$IP"
    sleep $INTERVAL
done
