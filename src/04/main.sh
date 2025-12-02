#!/bin/bash

source ./04/info.sh
source ./04/colors.sh
source ./04/output.sh

DEFAULT_COL1_BG=6    # black
DEFAULT_COL1_FONT=1  # white
DEFAULT_COL2_BG=2    # red
DEFAULT_COL2_FONT=4  # blue

CONFIG_FILE="config.conf"
if [ -f "$CONFIG_FILE" ]; then
    source "$CONFIG_FILE"
fi

COL1_BG=${column1_background:-$DEFAULT_COL1_BG}
COL1_FONT=${column1_font_color:-$DEFAULT_COL1_FONT}
COL2_BG=${column2_background:-$DEFAULT_COL2_BG}
COL2_FONT=${column2_font_color:-$DEFAULT_COL2_FONT}

get_info

LABEL_BG=$(get_color $COL1_BG)
LABEL_TEXT=$(get_text_color $COL1_FONT)
VALUE_BG=$(get_color $COL2_BG)
VALUE_TEXT=$(get_text_color $COL2_FONT)
RESET=$(reset_color)

output

echo

# Чек на использование defaults
if [ "${column1_background:-}" ]; then
    echo "Column 1 bg = $COL1_BG ($(get_color_name $COL1_BG))"
else
    echo "Column 1 bg = default ($(get_color_name $DEFAULT_COL1_BG))"
fi

if [ "${column1_font_color:-}" ]; then
    echo "Column 1 font color = $COL1_FONT ($(get_color_name $COL1_FONT))"
else
    echo "Column 1 font color = default ($(get_color_name $DEFAULT_COL1_FONT))"
fi

if [ "${column2_background:-}" ]; then
    echo "Column 2 bg = $COL2_BG ($(get_color_name $COL2_BG))"
else
    echo "Column 2 bg = default ($(get_color_name $DEFAULT_COL2_BG))"
fi

if [ "${column2_font_color:-}" ]; then
    echo "Column 2 font color = $COL2_FONT ($(get_color_name $COL2_FONT))"
else
    echo "Column 2 font color = default ($(get_color_name $DEFAULT_COL2_FONT))"
fi