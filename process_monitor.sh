#!/bin/bash
# Module 3: Process, service and disk analysis
set -o pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/common.sh"
ensure_directories
report="$REPORT_DIR/system_analysis_$(date '+%Y%m%d_%H%M%S').txt"

{
echo "LINUX PROCESS, SERVICE AND DISK ANALYSIS"
echo "Generated: $(date)"
echo
echo "TOP 5 PROCESSES BY CPU"
ps -eo pid,user,comm,%cpu,%mem --sort=-%cpu | head -n 6
echo
echo "PROCESS SEARCH"
read -r -p "Enter process name to search: " process_name
if [[ -n "$process_name" ]]; then
    if pgrep -a -f -- "$process_name"; then
        echo "Matching process(es) found."
    else
        echo "No process found matching: $process_name"
    fi
else
    echo "No process name entered; search skipped."
fi
echo
echo "SERVICE STATUS"
read -r -p "Enter service name (e.g. ssh or cron): " service_name
if [[ -n "$service_name" ]]; then
    if command -v systemctl >/dev/null 2>&1; then
        if systemctl is-active --quiet "$service_name" 2>/dev/null; then
            echo "$service_name: ACTIVE"
        else
            state=$(systemctl is-active "$service_name" 2>/dev/null || true)
            [[ -n "$state" ]] || state="not available"
            echo "$service_name: $state"
        fi
    else
        echo "systemctl is not available on this platform; service state cannot be checked."
    fi
else
    echo "No service name entered; service check skipped."
fi
echo
echo "DISK UTILIZATION"
df -hP "$SCRIPT_DIR"
echo
echo "LARGEST ITEMS IN PROJECT DIRECTORY"
du -ah "$SCRIPT_DIR" --exclude='./.git' 2>/dev/null | sort -hr | head -n 10
echo
echo "DISK THRESHOLD CHECK (80%)"
disk_pct=$(df -P "$SCRIPT_DIR" | awk 'NR==2 {gsub("%","",$5); print $5}')
if [[ "$disk_pct" =~ ^[0-9]+$ ]] && (( disk_pct >= 80 )); then
    echo "WARNING: Disk usage is ${disk_pct}% (threshold 80%)."
else
    echo "Disk usage is ${disk_pct}% - below 80% threshold."
fi
} | tee "$report"

echo
echo "Analysis report saved: $report"
