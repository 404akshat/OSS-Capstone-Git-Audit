#!/bin/bash
###############################################################################
# Script 4: Log File Analyzer
# Purpose: Parses system logs to count occurrences of a specific keyword.
# Logic: While-loop reads file line-by-line to avoid memory overhead.
###############################################################################

# Assigning command-line arguments to descriptive variables
# Defaulting to /var/log/syslog and 'error' if no arguments are provided
TARGET_LOG=${1:-"/var/log/syslog"}
SEARCH_TERM=${2:-"error"}
HIT_COUNTER=0

# --- PRE-FLIGHT CHECK ---
# Ensure the file exists and is readable before starting the loop
if [[ ! -f "$TARGET_LOG" ]]; then
    echo "CRITICAL ERROR: Log file '$TARGET_LOG' does not exist."
    exit 1
fi

echo "Scanning $TARGET_LOG for the term: '$SEARCH_TERM'..."

# --- WHILE-READ LOOP ---
# IFS= preserves whitespace; -r prevents backslash escapes from being interpreted
while IFS= read -r LOG_LINE; do
    # 'grep -iq' checks for the string (case-insensitive, quiet mode)
    if echo "$LOG_LINE" | grep -iq "$SEARCH_TERM"; then
        # Increment the counter using arithmetic expansion
        HIT_COUNTER=$((HIT_COUNTER + 1))
    fi
done < "$TARGET_LOG"

# Output the final findings
echo "AUDIT COMPLETE: Found $HIT_COUNTER instances of '$SEARCH_TERM'."

# Demonstrate use of 'tail' to show the most recent relevant entries
if [ "$HIT_COUNTER" -gt 0 ]; then
    echo "----------------------------------------------------------"
    echo "Displaying last 5 matching log entries:"
    grep -i "$SEARCH_TERM" "$TARGET_LOG" | tail -n 5
fi