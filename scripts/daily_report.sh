
#!/bin/bash

# Automated Daily Log Report Generator

# Identify project directories
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"

REPORT_DIR="$PROJECT_DIR/reports"

# Generate timestamp
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

# Define report filename
REPORT_FILE="$REPORT_DIR/report_$TIMESTAMP.txt"

# Ensure reports directory exists
mkdir -p "$REPORT_DIR"

# Generate report header
{
    echo "=========================================="
    echo "        DAILY SYSTEM LOG REPORT"
    echo "=========================================="
    echo "Generated on: $(date)"
    echo ""
    echo "=========================================="
    echo "             ANALYSIS RESULTS"
    echo "=========================================="
    echo ""
} > "$REPORT_FILE"

# Execute central analyzer and save output
if bash "$SCRIPT_DIR/log_analyzer.sh" >> "$REPORT_FILE" 2>&1; then
    echo "" >> "$REPORT_FILE"
    echo "REPORT STATUS: SUCCESS" >> "$REPORT_FILE"
    echo "Report generated successfully!"
else
    echo "" >> "$REPORT_FILE"
    echo "REPORT STATUS: FAILED" >> "$REPORT_FILE"
    echo "Report generation encountered an error."
fi

echo "Report location: $REPORT_FILE"
