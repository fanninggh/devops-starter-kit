#!/bin/bash

# DevOps Day 1 - System Check Script
echo "=== DevOps Journey - System Health Check ==="
echo "Timestamp: $(date)"
echo ""

# System Info
echo "1. SYSTEM INFORMATION:"
echo "   Hostname: $(hostname)"
echo "   Kernel: $(uname -r)"
echo "   Distribution: $(cat /etc/os-release | grep PRETTY_NAME | cut -d'"' -f2)"
echo ""

# Resource Usage
echo "2. RESOURCE USAGE:"
echo "   CPU Cores: $(nproc)"
echo "   Memory: $(free -h | awk '/^Mem:/ {print $3 "/" $2}') used"
echo "   Disk: $(df -h / | awk 'NR==2 {print $3 "/" $2}') used"
echo ""

# User Info
echo "3. USER INFORMATION:"
echo "   Current User: $(whoami)"
echo "   Home Directory: $HOME"
echo "   Shell: $SHELL"
echo ""

# Network Info
echo "4. NETWORK INFORMATION:"
echo "   IP Address: $(hostname -I 2>/dev/null || echo "Not available")"
echo ""

echo "=== Check completed successfully ==="
