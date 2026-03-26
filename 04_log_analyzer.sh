#!/bin/bash
# ==============================================================================
# Script Name: 04_log_analyzer.sh
# Purpose: Uses a while-read loop to count the word "ERROR" in a target log file.
# ==============================================================================

LOG_FILE="/var/log/mysql/error.log"
SEARCH_TERM="[ERROR]"
ERROR_COUNT=0

echo "Analyzing $LOG_FILE for '$SEARCH_TERM'..."

# Check if log file exists and is readable
if [ ! -r "$LOG_FILE" ]; then
    echo "Cannot read $LOG_FILE. Ensure it exists and you have sudo privileges."
    exit 1
fi

# Read the file line by line
while IFS= read -r line; do
    # If the line contains the search term, increment the counter
    if [[ "$line" == *"$SEARCH_TERM"* ]]; then
        ((ERROR_COUNT++))
    fi
done < "$LOG_FILE"

echo "----------------------------------------"
echo "Analysis Complete."
echo "Total '$SEARCH_TERM' entries found: $ERROR_COUNT"
echo "----------------------------------------"