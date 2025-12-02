#!/bin/bash

source ./03/info.sh
source ./03/colors.sh
source ./03/output.sh

if [ $# -ne 4 ]; then
    echo "Error: need 4 param"
    exit 1
fi

for param in $1 $2 $3 $4; do
    if [[ $param -lt 1 || $param -gt 6 ]]; then
        echo "Error: 1-6 parameters"
        exit 1
    fi
done

if [[ $1 -eq $2 ]]; then
    echo "Error: bg and font colors is similar"
    exit 1
fi

if [[ $3 -eq $4 ]]; then
    echo "Error: bg and font colors is similar"
    exit 1
fi

get_info

LABEL_BG=$(get_color $1)
LABEL_TEXT=$(get_text_color $2)
VALUE_BG=$(get_color $3)
VALUE_TEXT=$(get_text_color $4)
RESET=$(reset_color)

output
