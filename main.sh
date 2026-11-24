#!/bin/bash

set -euo pipefail

BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

CONFIG_FILE="$BASE_DIR/config/toolkit.conf"
LOG_DIR="$BASE_DIR/logs"
LOG_FILE="$LOG_DIR/toolkit.log"

mkdir -p "$LOG_DIR"

if [ -f "$CONFIG_FILE" ]; then
    source "$CONFIG_FILE"
fi

show_help() {
    echo
    echo "=============================================="
    echo "          LinuxOps-Toolkit"
    echo "   Linux System Administration Toolkit"
    echo "=============================================="
    echo
    echo "Usage:"
    echo "  ./main.sh [OPTION]"
    echo
    echo "Options:"
    echo "  --monitor     System monitoring"
    echo "  --users       User management audit"
    echo "  --backup      Create system backup"
    echo "  --security    Security audit"
    echo "  --report      Run complete toolkit report"
    echo "  --help        Display this help menu"
    echo
}

run_monitor() {
    bash "$BASE_DIR/modules/system_monitor.sh"
}

run_users() {
    bash "$BASE_DIR/modules/user_manager.sh"
}

run_backup() {
    bash "$BASE_DIR/modules/backup_service.sh"
}

run_security() {
    bash "$BASE_DIR/modules/security_audit.sh"
}

run_report() {
    echo
    echo "=============================================="
    echo "        LINUXOPS-TOOLKIT FULL REPORT"
    echo "=============================================="

    run_monitor

    echo
    run_users

    echo
    run_backup

    echo
    run_security

    echo
    echo "=============================================="
    echo "       FULL REPORT COMPLETED"
    echo "=============================================="
}

if [ "$#" -eq 0 ]; then
    show_help
    exit 0
fi

case "$1" in

    --monitor)
        run_monitor
        ;;

    --users)
        run_users
        ;;

    --backup)
        run_backup
        ;;

    --security)
        run_security
        ;;

    --report)
        run_report
        ;;

    --help|-h)
        show_help
        ;;

    *)
        echo "Error: Unknown option '$1'"
        show_help
        exit 1
        ;;

esac
