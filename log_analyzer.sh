#!/bin/bash
# Module 2B: Error and warning log analysis
set -o pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/common.sh"
ensure_directories

read -r -p "Enter log file path [default: $SAMPLE_DIR/sample_log.txt]: " log_file
log_file="${log_file:-$SAMPLE_DIR/sample_log.txt}"
if [[ ! -f "$log_file" || ! -r "$log_file" ]]; then
    echo "ERROR: File does not exist or is not readable: $log_file"
    log_activity "LOG_ANALYSIS" "FAILED" "$log_file"
    exit 1
fi

error_count=$(grep -iEc 'error' "$log_file" || true)
warning_count=$(grep -iEc 'warning' "$log_file" || true)
matches="$REPORT_DIR/log_matches_$(date '+%Y%m%d_%H%M%S').txt"
{
    echo "LOG ANALYSIS REPORT"
    echo "Generated: $(date)"
    echo "Input file: $log_file"
    echo "Total lines: $(wc -l < "$log_file")"
    echo "Error entries: $error_count"
    echo "Warning entries: $warning_count"
    echo
    echo "Most recent matching entries (maximum 10):"
    grep -iE 'error|warning' "$log_file" | tail -n 10 || true
    if [[ ! -s "$log_file" ]]; then echo "NOTE: Input log is empty."; fi
} > "$matches"

echo "LOG ANALYSIS SUMMARY"
echo "File            : $log_file"
echo "Error count     : $error_count"
echo "Warning count   : $warning_count"
echo "Total lines     : $(wc -l < "$log_file")"
echo "Recent matches:"
grep -iE 'error|warning' "$log_file" | tail -n 10 || echo "No matching entries found."
echo "Report saved    : $matches"
log_activity "LOG_ANALYSIS" "SUCCESS" "$log_file"
