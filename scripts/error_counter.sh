
#!/bin/bash

# Automated Log Analyzer - Error Counter

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
LOG_FILE="${1:-$PROJECT_DIR/logs/sample.log}"

# Check whether log file exists
# Check whether log file is empty
if [ ! -s "$LOG_FILE" ]; then
    echo "Error: Log file is empty!"
    exit 1
fi

# Count different log messages
ERROR_COUNT=$(grep -c "ERROR" "$LOG_FILE")
WARNING_COUNT=$(grep -c "WARNING" "$LOG_FILE")
SSH_FAILURES=$(grep -c "Failed password" "$LOG_FILE")

# Display summary
echo "================================"
echo "       LOG ANALYSIS REPORT"
echo "================================"

echo "Total log entries: $(wc -l < "$LOG_FILE")"
echo "Errors detected: $ERROR_COUNT"
echo "Warnings detected: $WARNING_COUNT"
echo "Failed SSH attempts: $SSH_FAILURES"

echo "================================"

if [ "$ERROR_COUNT" -gt 0 ]; then
    echo "STATUS: Errors require investigation."
else
    echo "STATUS: No errors detected."
fi
