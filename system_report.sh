#!/bin/bash
# Generate a combined system report using actual system commands.
set -o pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/common.sh"
ensure_directories
report="$REPORT_DIR/complete_system_report_$(date '+%Y%m%d_%H%M%S').txt"

{
echo "=================================================="
echo " COMPLETE LINUX ADMINISTRATION TOOLKIT REPORT"
echo " Generated: $(date)"
echo "=================================================="
echo
echo "[SYSTEM]"
hostname
uname -a
uptime
echo
echo "[MEMORY]"
free -h
echo
echo "[DISK]"
df -hP
echo
echo "[TOP PROCESSES]"
ps -eo pid,user,comm,%cpu,%mem --sort=-%cpu | head -n 11
echo
echo "[PROJECT FILE COUNTS]"
for dir in backups restored reports logs; do
    printf "%-12s : " "$dir"
    find "$SCRIPT_DIR/$dir" -type f 2>/dev/null | wc -l
done
echo
echo "[RECENT ACTIVITY]"
if [[ -f "$LOG_DIR/activity.log" ]]; then tail -n 10 "$LOG_DIR/activity.log"; else echo "No activity recorded yet."; fi
} > "$report"

cat "$report"
echo
echo "Complete report saved: $report"
