#!/bin/bash
# Module 1: Safe backup and restoration
set -o pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/common.sh"
ensure_directories

create_backup() {
    local source_dir destination_dir archive_name archive_path
    read -r -p "Enter source directory (e.g. $SAMPLE_DIR/StudentFiles): " source_dir
    if [[ ! -d "$source_dir" || ! -r "$source_dir" ]]; then
        echo "ERROR: Source directory does not exist or is not readable."
        log_activity "BACKUP" "FAILED" "Invalid source: $source_dir"
        return 1
    fi

    read -r -p "Enter backup destination [default: $BACKUP_DIR]: " destination_dir
    destination_dir="${destination_dir:-$BACKUP_DIR}"
    if ! mkdir -p "$destination_dir"; then
        echo "ERROR: Cannot create/access destination."
        log_activity "BACKUP" "FAILED" "Destination error: $destination_dir"
        return 1
    fi
    if [[ ! -w "$destination_dir" ]]; then
        echo "ERROR: Destination is not writable."
        log_activity "BACKUP" "FAILED" "Not writable: $destination_dir"
        return 1
    fi

    source_dir="$(cd "$source_dir" && pwd)"
    archive_name="$(basename "$source_dir")_$(date '+%Y%m%d_%H%M%S').tar.gz"
    archive_path="$destination_dir/$archive_name"

    if tar -czf "$archive_path" -C "$(dirname "$source_dir")" "$(basename "$source_dir")" \
       && tar -tzf "$archive_path" >/dev/null 2>&1; then
        echo
        echo "BACKUP SUCCESSFUL"
        echo "Archive       : $archive_path"
        echo "Created       : $(date '+%Y-%m-%d %H:%M:%S')"
        echo "Files archived: $(tar -tzf "$archive_path" | wc -l)"
        log_activity "BACKUP" "SUCCESS" "$archive_path"
    else
        echo "ERROR: Backup creation or integrity verification failed."
        rm -f "$archive_path"
        log_activity "BACKUP" "FAILED" "$archive_path"
        return 1
    fi
}

restore_backup() {
    echo "Available backup archives:"
    mapfile -t archives < <(find "$BACKUP_DIR" -maxdepth 1 -type f -name '*.tar.gz' -printf '%f\n' | sort)
    if [[ ${#archives[@]} -eq 0 ]]; then
        echo "No backup archives found in $BACKUP_DIR"
        return 1
    fi
    local i choice archive_path output_dir restore_name
    for i in "${!archives[@]}"; do
        printf '%d. %s\n' "$((i+1))" "${archives[$i]}"
    done
    read -r -p "Choose archive number: " choice
    if [[ ! "$choice" =~ ^[0-9]+$ ]] || (( choice < 1 || choice > ${#archives[@]} )); then
        echo "ERROR: Invalid selection."
        return 1
    fi
    archive_path="$BACKUP_DIR/${archives[$((choice-1))]}"
    if ! tar -tzf "$archive_path" >/dev/null 2>&1; then
        echo "ERROR: Archive is invalid or damaged."
        log_activity "RESTORE" "FAILED" "Invalid archive: $archive_path"
        return 1
    fi
    read -r -p "Restore parent folder [default: $RESTORE_DIR]: " output_dir
    output_dir="${output_dir:-$RESTORE_DIR}"
    mkdir -p "$output_dir" || { echo "ERROR: Cannot create output folder."; return 1; }

    # Each restore gets a new timestamped folder; existing files are never overwritten.
    restore_name="restore_$(date '+%Y%m%d_%H%M%S')"
    local staging="$output_dir/$restore_name"
    mkdir -p "$staging" || return 1
    if tar -xzf "$archive_path" -C "$staging"; then
        echo "RESTORE SUCCESSFUL"
        echo "Restored into : $staging"
        echo "Extracted items: $(find "$staging" -mindepth 1 | wc -l)"
        log_activity "RESTORE" "SUCCESS" "$archive_path -> $staging"
    else
        echo "ERROR: Restoration failed. Check archive and permissions."
        log_activity "RESTORE" "FAILED" "$archive_path"
        return 1
    fi
}

case "${1:-menu}" in
    backup) create_backup ;;
    restore) restore_backup ;;
    *)
        echo "1. Create backup"
        echo "2. Restore backup"
        read -r -p "Choose: " choice
        case "$choice" in
            1) create_backup ;;
            2) restore_backup ;;
            *) echo "Invalid choice." ;;
        esac
        ;;
esac
