#!/bin/bash
# sysreport.sh - saves a short system report to a text file.
# Usage: bash sysreport.sh

# Variables: the output file name includes today's date.
OUTPUT="report_$(date +%Y-%m-%d).txt"

# Commands to run, one per line.
COMMANDS=("uname -a" "whoami" "df -h" "free -h")

echo "System report created at $(date)" > "$OUTPUT"

# Loop through each command and save its output.
for cmd in "${COMMANDS[@]}"; do
    echo "" >> "$OUTPUT"
    echo "### $cmd" >> "$OUTPUT"
    $cmd >> "$OUTPUT" 2>&1
done

# Tell the user the script finished.
if [ -s "$OUTPUT" ]; then
    echo "Report saved to $OUTPUT"
else
    echo "Something went wrong: the report is empty."
fi
