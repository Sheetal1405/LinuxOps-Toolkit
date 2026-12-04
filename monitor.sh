#!/bin/bash
# Module 2A: Live system monitoring dashboard
set -o pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/common.sh"
ensure_directories

# CPU utilization is calculated from two /proc/stat samples, not load average.
read_cpu_counters() {
    awk '/^cpu / { idle=$5+$6; total=0; for(i=2;i<=NF;i++) total+=$i;
                   print total, idle; exit }' /proc/stat
}
read -r total1 idle1 < <(read_cpu_counters)
sleep 1
read -r total2 idle2 < <(read_cpu_counters)
total_delta=$((total2-total1))
idle_delta=$((idle2-idle1))
if (( total_delta > 0 )); then
    cpu_usage=$(( (100 * (total_delta-idle_delta)) / total_delta ))
else
    cpu_usage=0
fi

mem_total=$(awk '/MemTotal:/ {print $2}' /proc/meminfo)
mem_available=$(awk '/MemAvailable:/ {print $2}' /proc/meminfo)
mem_used=$((mem_total-mem_available))
if (( mem_total > 0 )); then mem_pct=$((100*mem_used/mem_total)); else mem_pct=0; fi

read -r disk_total disk_used disk_avail disk_pct < <(
    df -P -B1 "$SCRIPT_DIR" | awk 'NR==2 {gsub("%","",$5); print $2,$3,$4,$5}'
)
hostname_value=$(hostname)
kernel_value=$(uname -sr)
uptime_value=$(uptime -p 2>/dev/null || uptime)
cpu_threshold=80
mem_threshold=80
disk_threshold=80

echo
echo "=================================================="
echo "          LINUX SYSTEM MONITORING DASHBOARD"
echo "=================================================="
printf "%-22s : %s\n" "Hostname" "$hostname_value"
printf "%-22s : %s\n" "Kernel" "$kernel_value"
printf "%-22s : %s\n" "CPU Utilization" "${cpu_usage}%"
printf "%-22s : %s / %s MB\n" "Memory Used/Total" "$((mem_used/1024))" "$((mem_total/1024))"
printf "%-22s : %s%%\n" "Memory Usage" "$mem_pct"
printf "%-22s : %s%%\n" "Disk Usage" "$disk_pct"
printf "%-22s : %s GB\n" "Disk Total" "$((disk_total/1024/1024/1024))"
printf "%-22s : %s GB\n" "Disk Available" "$((disk_avail/1024/1024/1024))"
printf "%-22s : %s\n" "Uptime" "$uptime_value"
status="NORMAL"
(( cpu_usage >= cpu_threshold )) && echo "WARNING: CPU usage crossed ${cpu_threshold}%." && status="WARNING"
(( mem_pct >= mem_threshold )) && echo "WARNING: Memory usage crossed ${mem_threshold}%." && status="WARNING"
(( disk_pct >= disk_threshold )) && echo "WARNING: Disk usage crossed ${disk_threshold}%." && status="WARNING"
echo "Overall Status         : $status"
echo "=================================================="

report="$REPORT_DIR/monitor_$(date '+%Y%m%d_%H%M%S').txt"
{
    echo "LINUX SYSTEM MONITOR REPORT"
    echo "Generated: $(date)"
    echo "Hostname: $hostname_value"
    echo "Kernel: $kernel_value"
    echo "CPU utilization: ${cpu_usage}%"
    echo "Memory used: $((mem_used/1024)) MB / $((mem_total/1024)) MB (${mem_pct}%)"
    echo "Disk: $((disk_used/1024/1024/1024)) GB used / $((disk_total/1024/1024/1024)) GB total (${disk_pct}%)"
    echo "Available disk: $((disk_avail/1024/1024/1024)) GB"
    echo "Uptime: $uptime_value"
    echo "Overall status: $status"
} > "$report"
echo "Report saved: $report"
