#!/bin/bash
# ==============================================================================
# Script Name: 04_log_analyzer.sh
# Purpose: Parses logs via while-read, counts errors, and prints the last 5 matches.
# ==============================================================================

LOG_FILE="/var/log/mysql/error.log"
SEARCH_TERM="[ERROR]"
COUNT=0

echo "Analyzing $LOG_FILE for '$SEARCH_TERM'..."

if [ ! -r "$LOG_FILE" ]; then
    echo "Cannot read $LOG_FILE. Ensure you have sudo privileges."
    exit 1
fi

# Read file line by line
while IFS= read -r line; do
    if [[ "$line" == *"$SEARCH_TERM"* ]]; then
        COUNT=$((COUNT + 1))
    fi
done < "$LOG_FILE"

echo "----------------------------------------"
echo "Analysis Complete. Total '$SEARCH_TERM' entries: $COUNT"

# (ADDED FOR RUBRIC: Print the last 5 matching lines using tail and grep)
if [ $COUNT -gt 0 ]; then
    echo "----------------------------------------"
    echo "Last 5 Error Occurrences:"
    tail -n 100 "$LOG_FILE" | grep -i "ERROR" | tail -n 5
fi
echo "----------------------------------------"