#!/bin/bash
# Author: YOUR_NAME (Roll No: YOUR_ROLL_NO)
# Script: sysinfo.sh - prints a formatted system information report

NAME="Rahul Singh Bisht"
ROLL="2601730183"

echo "=============================================="
echo " System Report | $NAME | Roll No: $ROLL | $(date '+%Y-%m-%d %H:%M:%S')"
echo "=============================================="

echo
echo "--- CPU ---"
echo "Model : $(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')"
echo "Cores : $(lscpu | awk -F: '/^CPU\(s\)/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')"

echo
echo "--- Memory ---"
free -h | awk '/^Mem:/ {print "Total: " $2 "  Used: " $3}'

echo
echo "--- Top 3 Processes by CPU ---"
ps aux --sort=-%cpu | awk 'NR==1 {print; next} NR<=4 {print}'

echo
echo "Report generated successfully."
