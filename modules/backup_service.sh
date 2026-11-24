#!/bin/bash

set -euo pipefail

BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$BASE_DIR/config/toolkit.conf"

mkdir -p "$BACKUP_DIR"
mkdir -p "$(dirname "$LOG_FILE")"

TIMESTAMP=$(date '+%Y%m%d_%H%M%S')
BACKUP_FILE="$BACKUP_DIR/linuxops_backup_$TIMESTAMP.tar.gz"

log_message() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') | $1" >> "$LOG_FILE"
}

echo "======================================"
echo "       BACKUP SERVICE"
echo "======================================"

echo
echo "Source:"
echo "$BACKUP_SOURCE"

echo
echo "Backup location:"
echo "$BACKUP_DIR"

echo
echo "Creating compressed backup..."

tar --exclude="$BACKUP_DIR" \
    --exclude="$LOG_FILE" \
    -czf "$BACKUP_FILE" \
    -C "$(dirname "$BACKUP_SOURCE")" \
    "$(basename "$BACKUP_SOURCE")"

echo
echo "Backup created successfully:"
echo "$BACKUP_FILE"

echo
echo "Removing backups older than $RETENTION_DAYS days..."

find "$BACKUP_DIR" \
    -type f \
    -name "*.tar.gz" \
    -mtime +"$RETENTION_DAYS" \
    -delete

echo
echo "Current backups:"
ls -lh "$BACKUP_DIR"

log_message "Backup created: $BACKUP_FILE"

echo
echo "Backup service completed."
