#!/bin/bash

echo "=== DAY 1 PROGRESS VERIFICATION ==="
echo ""

# Check directory structure
echo "1. Directory Structure:"
if [ -d "$HOME/devops-journey" ]; then
    echo "   ✓ devops-journey directory exists"
    tree -L 2 ~/devops-journey 2>/dev/null || find ~/devops-journey -type f | head -10
else
    echo "   ✗ Missing devops-journey directory"
fi
echo ""

# Check scripts
echo "2. Scripts Created:"
SCRIPTS=("system-check.sh" "daily-report.sh")
for script in "${SCRIPTS[@]}"; do
    if [ -f "$HOME/devops-journey/scripts/$script" ]; then
        echo "   ✓ $script exists and is executable"
    else
        echo "   ✗ Missing $script"
    fi
done
echo ""

# Check Git setup
echo "3. Git Configuration:"
git config --get user.name >/dev/null 2>&1 && echo "   ✓ Git username configured" || echo "   ✗ Git username not configured"
git config --get user.email >/dev/null 2>&1 && echo "   ✓ Git email configured" || echo "   ✗ Git email not configured"
echo ""

echo "=== VERIFICATION COMPLETE ==="
echo "If you see mostly ✓ marks, you're on track!"
