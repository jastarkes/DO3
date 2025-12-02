#!/bin/bash

get_color() {
    case $1 in
        1) echo "\033[47m" ;;  # white bg
        2) echo "\033[41m" ;;  # red bg
        3) echo "\033[42m" ;;  # green bg
        4) echo "\033[44m" ;;  # blue bg
        5) echo "\033[45m" ;;  # purple bg
        6) echo "\033[40m" ;;  # black bg
    esac
}

get_text_color() {
    case $1 in
        1) echo "\033[37m" ;;  # white text
        2) echo "\033[31m" ;;  # red text
        3) echo "\033[32m" ;;  # green text
        4) echo "\033[34m" ;;  # blue text
        5) echo "\033[35m" ;;  # purple text
        6) echo "\033[30m" ;;  # black text
    esac
}

get_color_name() {
    case $1 in
        1) echo "white" ;;
        2) echo "red" ;;
        3) echo "green" ;;
        4) echo "blue" ;;
        5) echo "purple" ;;
        6) echo "black" ;;
    esac
}

reset_color() {
    echo "\033[0m"
}