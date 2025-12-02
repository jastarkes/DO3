#!/bin/bash

START_TIME=$(date +%s.%N)

if [ $# -ne 1 ]; then
    echo "Usage: $0 <directory_path>"
    exit 1
fi

DIR_PATH="$1"

if [[ ! "$DIR_PATH" =~ /$ ]]; then
    echo "Error: Path must end with '/'"
    exit 1
fi

if [ ! -d "$DIR_PATH" ]; then
    echo "Error: Directory does not found"
    exit 1
fi

TOTAL_FOLDERS=$(find "$DIR_PATH" -type d 2>/dev/null | wc -l)
echo "Total number of folders (including all nested ones) = $TOTAL_FOLDERS"

echo "TOP 5 folders of maximum size arranged in descending order (path and size):"
du -h "$DIR_PATH"*/ 2>/dev/null | sort -hr | head -5 | nl | while read num size path; do
    echo "$num - $path, $size"
done

TOTAL_FILES=$(find "$DIR_PATH" -type f 2>/dev/null | wc -l)
echo "Total number of files = $TOTAL_FILES"

# подсчет файлов по типам
CONF_FILES=$(find "$DIR_PATH" -type f -name "*.conf" 2>/dev/null | wc -l)
TEXT_FILES=$(find "$DIR_PATH" -type f \( -name "*.txt" -o -name "*.text" \) 2>/dev/null | wc -l)
EXEC_FILES=$(find "$DIR_PATH" -type f -executable 2>/dev/null | wc -l)
LOG_FILES=$(find "$DIR_PATH" -type f -name "*.log" 2>/dev/null | wc -l)
ARCHIVE_FILES=$(find "$DIR_PATH" -type f \( -name "*.zip" -o -name "*.tar" -o -name "*.gz" -o -name "*.rar" -o -name "*.7z" \) 2>/dev/null | wc -l)
SYMLINKS=$(find "$DIR_PATH" -type l 2>/dev/null | wc -l)

echo "Number of:"
echo "Configuration files (with the .conf extension) = $CONF_FILES"
echo "Text files = $TEXT_FILES"
echo "Executable files = $EXEC_FILES"
echo "Log files (with the extension .log) = $LOG_FILES"
echo "Archive files = $ARCHIVE_FILES"
echo "Symbolic links = $SYMLINKS"

echo "TOP 10 files of maximum size arranged in descending order (path, size and type):"
find "$DIR_PATH" -type f -exec du -h {} + 2>/dev/null | sort -hr | head -10 | nl | while read num size path; do
    ext="${path##*.}"
    if [ "$ext" = "$path" ]; then
        type="file"
    else
        type="$ext"
    fi
    echo "$num - $path, $size, $type"
done

echo "TOP 10 executable files of the maximum size arranged in descending order (path, size and MD5 hash of file):"
find "$DIR_PATH" -type f -executable -exec du -h {} + 2>/dev/null | sort -hr | head -10 | nl | while read num size path; do
    hash=$(md5sum "$path" 2>/dev/null | cut -d' ' -f1)
    echo "$num - $path, $size, $hash"
done

END_TIME=$(date +%s.%N)
EXECUTION_TIME=$(echo "$END_TIME - $START_TIME" | bc)
echo "Script execution time (in seconds) = $EXECUTION_TIME"