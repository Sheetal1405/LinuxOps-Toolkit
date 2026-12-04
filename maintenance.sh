#!/bin/bash
# Module 4: Safe maintenance and validation
set -o pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/common.sh"
ensure_directories
report="$REPORT_DIR/maintenance_$(date '+%Y%m%d_%H%M%S').txt"

{
echo "AUTOMATED MAINTENANCE REPORT"
echo "Generated: $(date)"
echo
echo "1. DEMO TEMPORARY FILE SCAN (DRY RUN)"
mapfile -t candidates < <(find "$TEMP_DEMO_DIR" -maxdepth 1 -type f -print)
if [[ ${#candidates[@]} -eq 0 ]]; then
    echo "No eligible files found in $TEMP_DEMO_DIR"
else
    printf '%s\n' "${candidates[@]}"
    echo "Eligible file count: ${#candidates[@]}"
    read -r -p "Move these demo files to review folder? (yes/no): " confirm
    if [[ "$confirm" == "yes" ]]; then
        for file in "${candidates[@]}"; do
            mv -- "$file" "$REVIEW_DIR/" && echo "MOVED: $(basename "$file")" \
                || echo "FAILED: $file"
        done
    else
        echo "Cleanup skipped by user. No files deleted."
    fi
fi
echo
echo "2. ARCHIVE OLDER PROJECT LOGS"
archive="$LOG_DIR/old_logs_$(date '+%Y%m%d_%H%M%S').tar.gz"
mapfile -t old_logs < <(find "$LOG_DIR" -maxdepth 1 -type f -name '*.log' ! -name 'activity.log' -mtime +0 -print)
if [[ ${#old_logs[@]} -gt 0 ]]; then
    if tar -czf "$archive" "${old_logs[@]}"; then
        echo "Archived ${#old_logs[@]} old log file(s) to $archive"
    else
        echo "ERROR: Log archive operation failed."
    fi
else
    echo "No older project-generated .log files found; nothing to archive."
fi
echo
echo "3. VALIDATION"
for script in "$SCRIPT_DIR"/*.sh; do
    if bash -n "$script"; then
        echo "PASS syntax: $(basename "$script")"
    else
        echo "FAIL syntax: $(basename "$script")"
    fi
done
} | tee "$report"

echo
echo "Maintenance report saved: $report"
