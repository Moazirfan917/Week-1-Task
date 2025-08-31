#!/bin/bash

LOG_FILE="/var/log/auth.log"
ALERT_LOG="/var/log/login_alerts.log"
PATTERNS="Failed password|Invalid user|authentication failure"

echo "-------------------------------------------"
echo " Unauthorized Login Alert System"
echo " Monitoring: $LOG_FILE"
echo " Alerts saved to: $ALERT_LOG"
echo " Patterns: $PATTERNS"
echo "-------------------------------------------"
echo " Press Ctrl+C to stop."
echo

tail -Fn0 "$LOG_FILE" | while read -r LINE; do
    if echo "$LINE" | grep -E "$PATTERNS" > /dev/null; then
        ALERT_TIME=$(date '+%Y-%m-%d %H:%M:%S')
        ALERT_MSG="[${ALERT_TIME}] ALERT: Unauthorized login attempt detected!"
        echo "$ALERT_MSG"
        echo "$ALERT_MSG -> $LINE" >> "$ALERT_LOG"
    fi
done

