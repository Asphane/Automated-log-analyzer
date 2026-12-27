
#!/bin/bash

# SSH Failure Detection Script

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
LOG_FILE="$PROJECT_DIR/logs/ssh_test.log"

THRESHOLD=3

# Check if the log file exists
if [ ! -f "$LOG_FILE" ]; then
    echo "Error: Log file not found!"
    exit 1
fi

echo "======================================"
echo "       SSH SECURITY ANALYZER"
echo "======================================"

echo "Alert threshold: $THRESHOLD failed attempts"
echo ""

# Extract IP addresses and count failed attempts
awk '
/Failed password/ {
    for (i = 1; i <= NF; i++) {
        if ($i == "from") {
            ip = $(i+1)
            attempts[ip]++
            break
        }
    }
}

END {
    for (ip in attempts) {
        printf "%d %s\n", attempts[ip], ip
    }
}
' "$LOG_FILE" | sort -rn | while read -r count ip
do

    echo "IP: $ip | Failed attempts: $count"

    if [ "$count" -ge "$THRESHOLD" ]; then
        echo "SECURITY ALERT: Suspicious activity detected!"
    else
        echo "STATUS: Normal"
    fi

    echo ""

done

echo "======================================"
echo "       ANALYSIS COMPLETED"
echo "======================================"
