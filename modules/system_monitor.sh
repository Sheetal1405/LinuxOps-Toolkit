#!/bin/bash

set -euo pipefail

BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$BASE_DIR/config/toolkit.conf"

mkdir -p "$(dirname "$LOG_FILE")"

log_message() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') | $1" >> "$LOG_FILE"
}

echo "======================================"
echo "       SYSTEM MONITOR"
echo "======================================"

echo
echo "Hostname:"
hostname

echo
echo "Current Date and Time:"
date

echo
echo "CPU Usage:"
CPU_USAGE=$(top -bn1 | awk '/Cpu\(s\)/ {print 100 - $8}')
printf "%.2f%%\n" "$CPU_USAGE"

if (( $(echo "$CPU_USAGE >= $CPU_THRESHOLD" | bc -l) )); then
    echo "ALERT: CPU usage is above ${CPU_THRESHOLD}%"
    log_message "CPU ALERT: ${CPU_USAGE}%"
else
    echo "CPU Status: Normal"
fi

echo
echo "Memory Usage:"
free -h

RAM_USAGE=$(free | awk '/Mem:/ {printf "%.0f", ($3/$2)*100}')

if [ "$RAM_USAGE" -ge "$RAM_THRESHOLD" ]; then
    echo "ALERT: RAM usage is above ${RAM_THRESHOLD}%"
    log_message "RAM ALERT: ${RAM_USAGE}%"
else
    echo "RAM Status: Normal"
fi

echo
echo "Disk Usage:"
df -h /

DISK_USAGE=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

if [ "$DISK_USAGE" -ge "$DISK_THRESHOLD" ]; then
    echo "ALERT: Disk usage is above ${DISK_THRESHOLD}%"
    log_message "DISK ALERT: ${DISK_USAGE}%"
else
    echo "Disk Status: Normal"
fi

echo
echo "Top 5 Processes:"
ps aux --sort=-%cpu | head -n 6

log_message "System monitoring completed successfully."

echo
echo "System monitoring completed."
