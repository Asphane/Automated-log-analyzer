
#!/bin/bash
set -e
# Centralized Linux Log Analyzer

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "########################################"
echo "       AUTOMATED LOG ANALYZER"
echo "########################################"

echo ""
echo "PHASE 1: GENERAL LOG ANALYSIS"
echo "----------------------------------------"

bash "$SCRIPT_DIR/error_counter.sh"

echo ""
echo "PHASE 2: SSH SECURITY ANALYSIS"
echo "----------------------------------------"

bash "$SCRIPT_DIR/ssh_failure_detector.sh"

echo ""
echo "########################################"
echo "       ANALYSIS FINISHED"
echo "########################################"
