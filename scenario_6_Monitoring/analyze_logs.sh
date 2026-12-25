#!/bin/bash

report="log_analysis_report.txt"

# FIX: check readability and collect logs safely
logs=$(sudo grep -RihE 'network|connection|ssh|firewall|blocked|packet' /var/log 2>/dev/null)

echo "Network Log Analysis Report" > "$report"
echo "Date: $(date)" >> "$report"

if [ -z "$logs" ]; then
    echo "" >> "$report"
    echo "WARNING: No readable log files found." >> "$report"
    echo "Analysis aborted." >> "$report"
    echo "No readable logs found. Report saved in $report"
    exit 1
fi

echo "" >> "$report"
echo "1. Last 10 Network Events:" >> "$report"
echo "$logs" | grep -Ei 'network|connection|ssh|firewall|blocked|packet' | tail -n 10 >> "$report"

echo "" >> "$report"
echo "2. IP Addresses and Their Counts:" >> "$report"
echo "$logs" | grep -Ei 'network|connection|ssh|firewall|blocked|packet' |
    grep -Eo '([0-9]{1,3}\.){3}[0-9]{1,3}' |
    sort | uniq -c | sort -rn >> "$report"

echo "" >> "$report"
echo "3. Suspicious Failed Attempts (>= 3):" >> "$report"
echo "$logs" | grep -Ei 'Failed password|Invalid user|authentication failure' |
    grep -Eo '([0-9]{1,3}\.){3}[0-9]{1,3}' |
    sort | uniq -c |
    awk '$1 >= 3 {print "IP:", $2, "- Failed attempts:", $1}' >> "$report"

echo "" >> "$report"
echo "Log analysis completed." >> "$report"

echo "Analysis completed successfully!"
echo "Report saved in $report"