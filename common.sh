#!/bin/bash
# Shared helper functions for Linux Administration Toolkit
set -o pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$PROJECT_DIR/backups"
RESTORE_DIR="$PROJECT_DIR/restored"
REPORT_DIR="$PROJECT_DIR/reports"
LOG_DIR="$PROJECT_DIR/logs"
SAMPLE_DIR="$PROJECT_DIR/sample_data"
TEMP_DEMO_DIR="$PROJECT_DIR/temp_demo"
REVIEW_DIR="$PROJECT_DIR/review"

ensure_directories() {
    mkdir -p "$BACKUP_DIR" "$RESTORE_DIR" "$REPORT_DIR" "$LOG_DIR" \
             "$TEMP_DEMO_DIR" "$REVIEW_DIR"
}

pause_screen() {
    echo
    read -r -p "Press Enter to continue..." _
}

log_activity() {
    local operation="$1"
    local status="$2"
    local details="$3"
    ensure_directories
    printf '%s | %-12s | %-7s | %s\n' \
        "$(date '+%Y-%m-%d %H:%M:%S')" "$operation" "$status" "$details" \
        >> "$LOG_DIR/activity.log"
}

safe_read_dir() {
    local prompt="$1"
    local value
    read -r -p "$prompt" value
    printf '%s' "$value"
}
