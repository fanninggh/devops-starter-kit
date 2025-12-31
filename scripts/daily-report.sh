#!/bin/bash

REPORT_DIR="$HOME/devops-journey/reports"
mkdir -p "$REPORT_DIR"

REPORT_FILE="$REPORT_DIR/report-$(date +%Y-%m-%d).txt"

echo "=== DAILY DEVOPS PROGRESS REPORT ===" > "$REPORT_FILE"
echo "Date: $(date)" >> "$REPORT_FILE"
echo "Day: 1" >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

echo "1. Topics Covered Today:" >> "$REPORT_FILE"
echo "   - Linux basic commands" >> "$REPORT_FILE"
echo "   - File permissions" >> "$REPORT_FILE"
echo "   - Bash scripting basics" >> "$REPORT_FILE"
echo "   - Git initialization" >> "$REPORT_FILE"
echo "   - Text editors (nano/vim)" >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

echo "2. Files Created:" >> "$REPORT_FILE"
find ~/devops-journey -type f -name "*.sh" -o -name "*.txt" -o -name "*.md" | sort >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

echo "3. System Status:" >> "$REPORT_FILE"
echo "   Uptime: $(uptime -p)" >> "$REPORT_FILE"
echo "   Load Average: $(uptime | awk -F'load average:' '{print $2}')" >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

echo "4. Next Steps:" >> "$REPORT_FILE"
echo "   - Practice 10 more Linux commands" >> "$REPORT_FILE"
echo "   - Create GitHub repository" >> "$REPORT_FILE"
echo "   - Learn about processes" >> "$REPORT_FILE"

echo "Report saved to: $REPORT_FILE"
cat "$REPORT_FILE"
