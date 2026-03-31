#!/bin/bash
# ============================================================
# Script 4: Log File Analyzer
# Author: Debadrita Pal| Course: Open Source Software

# --- Command-line arguments ---
# $1 = log file path (optional, auto-detected if not given)
# $2 = keyword to search (defaults to "error" if not given)
LOGFILE=$1
KEYWORD=${2:-"error"}    # Default keyword is 'error'
 
# --- Counter variable starts at zero ---
COUNT=0
 
echo "========================================================"
echo "             LOG FILE ANALYZER"
echo "========================================================"
echo ""
 
# --- If no log file was passed as $1, find one automatically ---
if [ -z "$LOGFILE" ]; then
    echo "  No log file specified. Auto-detecting..."
 
    # Try standard Ubuntu/Debian log file locations in order
    for CANDIDATE in \
        "/var/log/syslog" \
        "/var/log/auth.log" \
        "/var/log/kern.log" \
        "/var/log/dpkg.log" \
        "/var/log/apt/history.log"; do
 
        # Check file exists AND is readable by this user
        if [ -f "$CANDIDATE" ] && [ -r "$CANDIDATE" ]; then
            LOGFILE="$CANDIDATE"
            echo "  Found readable log: $LOGFILE"
            break
        fi
    done
 
    # If still nothing found, create a sample log file to demonstrate
    if [ -z "$LOGFILE" ]; then
        echo "  No system log readable. Creating a sample log..."
        LOGFILE="/tmp/python_audit_sample.log"
        # Use heredoc to write multiple lines into the file
        cat > "$LOGFILE" << 'EOF'
2024-03-01 08:00:01 INFO  Python 3.12 interpreter started
2024-03-01 08:00:02 INFO  Loading standard library modules
2024-03-01 08:00:03 WARNING deprecated API used in legacy_script.py line 42
2024-03-01 08:00:04 ERROR ModuleNotFoundError: No module named 'requests'
2024-03-01 08:00:05 INFO  Attempting pip install requests
2024-03-01 08:00:06 ERROR Network timeout — pip could not reach PyPI
2024-03-01 08:00:07 WARNING retrying connection, attempt 1 of 3
2024-03-01 08:00:08 WARNING retrying connection, attempt 2 of 3
2024-03-01 08:00:09 ERROR SSL certificate verification failed
2024-03-01 08:00:10 INFO  Switched to offline mode
2024-03-01 08:00:11 WARNING disk usage at 87% on /var partition
2024-03-01 08:00:12 ERROR PermissionError: cannot write to /var/log/app.log
2024-03-01 08:00:13 INFO  Falling back to /tmp for log output
2024-03-01 08:00:14 INFO  Application running in degraded mode
2024-03-01 08:00:15 ERROR FileNotFoundError: config.yaml missing
EOF
        echo "  Sample log created at: $LOGFILE"
    fi
fi
 
echo ""
 
# --- if-then: check the file actually exists before reading ---
if [ ! -f "$LOGFILE" ]; then
    echo "  ERROR: '$LOGFILE' does not exist."
    echo "  Usage: bash script4_log_analyzer.sh /path/to/logfile [keyword]"
    exit 1
fi
 
# --- do-while style retry: if file is empty, wait and retry up to 3 times ---
ATTEMPT=1
while [ ! -s "$LOGFILE" ] && [ $ATTEMPT -le 3 ]; do
    echo "  WARNING: Log file is empty. Retry attempt $ATTEMPT of 3..."
    sleep 1
    ATTEMPT=$((ATTEMPT + 1))
done
 
# Check again after retries
if [ ! -s "$LOGFILE" ]; then
    echo "  ERROR: Log file is still empty after retries. Exiting."
    exit 1
fi
 
# Show file stats before scanning
echo "  Log file : $LOGFILE"
echo "  Keyword  : '$KEYWORD'"
echo "  Total lines: $(wc -l < "$LOGFILE" | tr -d ' ')"
echo ""
echo "  Scanning line by line..."
echo ""
 
# --- while read loop: read the log file ONE LINE AT A TIME ---
# IFS= preserves whitespace at start of lines
# -r prevents backslash characters being interpreted
while IFS= read -r LINE; do
 
    # --- if-then inside the loop: check if this line contains the keyword ---
    # grep -iq = case-insensitive search, -q = quiet (no output, just exit code)
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))    # Increment the counter variable
    fi
 
done < "$LOGFILE"    # Feed file into while loop using input redirection
 
# --- Print results summary ---
echo "--------------------------------------------------------"
echo "  RESULTS"
echo "--------------------------------------------------------"
echo ""
echo "  Keyword '$KEYWORD' found $COUNT time(s) in $LOGFILE"
echo ""
 
# --- Print last 5 matching lines using grep piped into tail ---
echo "  Last 5 lines containing '$KEYWORD':"
echo ""
grep -i "$KEYWORD" "$LOGFILE" | tail -5 | while IFS= read -r MATCH; do
    echo "    >> $MATCH"
done
 
echo ""
echo "========================================================"