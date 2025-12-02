#!/bin/bash

get_info() {
    HOSTNAME=$(hostname)
    TIMEZONE=$(timedatectl | grep "Time zone" | awk '{print $3, $4, $5}')
    USER=$(whoami)
    OS=$(lsb_release -d | cut -f2)
    DATE=$(date "+%d %b %Y %H:%M:%S")
    UPTIME=$(uptime -p | sed 's/up //')
    UPTIME_SEC=$(awk '{print int($1)}' /proc/uptime)

    IP=$(ip route get 8.8.8.8 | grep -oP 'src \K\S+')
    MASK=$(ip route | grep $IP | grep -oP 'src \K\S+/\d+' | cut -d'/' -f2 | head -1)
    if [ ! -z "$MASK" ]; then
        MASK=$(python3 -c "import ipaddress; print(str(ipaddress.IPv4Network('0.0.0.0/$MASK', strict=False).netmask))" 2>/dev/null || echo "255.255.255.0")
    fi
    GATEWAY=$(ip route | grep default | awk '{print $3}' | head -1)

    RAM_INFO=$(free -b | grep "Mem:")
    RAM_TOTAL=$(echo $RAM_INFO | awk '{printf "%.3f", $2/1024/1024/1024}')
    RAM_USED=$(echo $RAM_INFO | awk '{printf "%.3f", $3/1024/1024/1024}')
    RAM_FREE=$(echo $RAM_INFO | awk '{printf "%.3f", $4/1024/1024/1024}')

    SPACE_INFO=$(df / | tail -1)
    SPACE_ROOT=$(echo $SPACE_INFO | awk '{printf "%.2f", $2/1024}')
    SPACE_ROOT_USED=$(echo $SPACE_INFO | awk '{printf "%.2f", $3/1024}')
    SPACE_ROOT_FREE=$(echo $SPACE_INFO | awk '{printf "%.2f", $4/1024}')
}