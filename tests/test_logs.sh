
#!/bin/bash

# Automated tests for the log analyze


#!/bin/bash

# Automated tests for the log analyzer

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

PASS=0
FAIL=0

echo "================================"
echo "       LOG ANALYZER TESTS"
echo "================================"

OUTPUT=$(bash "$PROJECT_DIR/scripts/error_counter.sh")

run_test() {
    TEST_NAME="$1"
    EXPECTED="$2"

    if echo "$OUTPUT" | grep -qF "$EXPECTED"; then
        echo "$TEST_NAME - PASS"
        ((PASS++))
    else
        echo "$TEST_NAME - FAIL"
        ((FAIL++))
    fi
}

run_test "Total log entries" "Total log entries: 10"
run_test "Error count" "Errors detected: 3"
run_test "Warning count" "Warnings detected: 2"
run_test "Failed SSH attempts" "Failed SSH attempts: 3"
echo ""
echo "================================"
echo "      SSH DETECTOR TESTS"
echo "================================"

SSH_OUTPUT=$(bash "$PROJECT_DIR/scripts/ssh_failure_detector.sh")

if echo "$SSH_OUTPUT" | grep -qF "IP: 192.168.1.20 | Failed attempts: 4"; then
    echo "Test 5: Suspicious IP count - PASS"
    ((PASS++))
else
    echo "Test 5: Suspicious IP count - FAIL"
    ((FAIL++))
fi

if echo "$SSH_OUTPUT" | grep -qF "SECURITY ALERT: Suspicious activity detected!"; then
    echo "Test 6: Security alert detection - PASS"
    ((PASS++))
else
    echo "Test 6: Security alert detection - FAIL"
    ((FAIL++))
fi

if echo "$SSH_OUTPUT" | grep -qF "IP: 192.168.1.30 | Failed attempts: 2" && echo "$SSH_OUTPUT" | grep -qF "STATUS: Normal"; then
    echo "Test 7: Normal IP detection - PASS"
    ((PASS++))
else
    echo "Test 7: Normal IP detection - FAIL"
    ((FAIL++))
fi
echo "================================"
echo "           TEST SUMMARY"
echo "================================"
echo "Passed: $PASS"
echo "Failed: $FAIL"

if [ "$FAIL" -eq 0 ]; then
    echo "RESULT: ALL TESTS PASSED"
    exit 0
else
    echo "RESULT: TESTS FAILED"
    exit 1
f
fi
