#!/bin/bash

output() {
    OUTPUT="HOSTNAME = $HOSTNAME
    TIMEZONE = $TIMEZONE
    USER = $USER
    OS = $OS
    DATE = $DATE
    UPTIME = $UPTIME
    UPTIME_SEC = $UPTIME_SEC
    IP = $IP
    MASK = $MASK
    GATEWAY = $GATEWAY
    RAM_TOTAL = $RAM_TOTAL GB
    RAM_USED = $RAM_USED GB
    RAM_FREE = $RAM_FREE GB
    SPACE_ROOT = $SPACE_ROOT MB
    SPACE_ROOT_USED = $SPACE_ROOT_USED MB
    SPACE_ROOT_FREE = $SPACE_ROOT_FREE MB"
    
    echo "$OUTPUT"
}

save_to_file() {
    echo
    read -p "Записать данные в файл? (Y/N): " answer
    
    if [[ "$answer" == "Y" || "$answer" == "y" ]]; then
        filename=$(date "+%d_%m_%y_%H_%M_%S.status")
        echo "$OUTPUT" > "$filename"
        echo "Данные сохранены в файл: $filename"
    else
        echo "Данные не сохранены"
    fi
}