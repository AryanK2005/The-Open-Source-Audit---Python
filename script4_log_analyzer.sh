#!/bin/bash
# Script 4: Log File Analyzer

echo "======================================"
echo "       Log File Analyzer              "
echo "======================================"

LOG_FILE="/var/log/syslog"

# Some Linux distros (e.g. newer Ubuntu or Fedora) might use journalctl instead of syslog
if [ ! -f "$LOG_FILE" ]; then
    echo "Note: $LOG_FILE not found. Checking /var/log/messages instead..."
    LOG_FILE="/var/log/messages"
fi

echo "Analyzing logs in: $LOG_FILE"

if [ -f "$LOG_FILE" ]; then
    # Count Python-related lines
    PYTHON_LINES=$(grep -i "python" "$LOG_FILE" 2>/dev/null | wc -l)
    
    # Count errors/warnings related to Python
    PYTHON_ERRORS=$(grep -i "python" "$LOG_FILE" 2>/dev/null | grep -iE "error|warn|fail" | wc -l)

    echo -e "\nTotal Python-related events found: $PYTHON_LINES"
    echo "Total Python-related ERRORS/WARNINGS found: $PYTHON_ERRORS"
    
    if [ "$PYTHON_ERRORS" -gt 0 ]; then
        echo -e "\nRecent Python Errors/Warnings:"
        grep -i "python" "$LOG_FILE" 2>/dev/null | grep -iE "error|warn|fail" | tail -n 5
    fi
else
    echo "Log file not found or inaccessible. (You might need to run with sudo)"
fi

echo "======================================"
