#!/bin/bash
# Main entry point: Linux System Administration & Automation Toolkit
set -o pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/common.sh"
ensure_directories

while true; do
    clear 2>/dev/null || true
    echo "======================================================"
    echo "       LINUX SYSTEM ADMINISTRATION TOOLKIT"
    echo "======================================================"
    echo "1.  File Backup"
    echo "2.  File Restoration"
    echo "3.  System Monitoring Dashboard"
    echo "4.  Log File Analysis"
    echo "5.  Process and Service Monitoring"
    echo "6.  Disk Utilization Analysis"
    echo "7.  Automated System Maintenance"
    echo "8.  Generate Complete System Report"
    echo "9.  View Generated Reports"
    echo "0.  Exit"
    echo "======================================================"
    read -r -p "Enter your choice: " choice

    case "$choice" in
        1) bash "$SCRIPT_DIR/backup.sh" backup; pause_screen ;;
        2) bash "$SCRIPT_DIR/backup.sh" restore; pause_screen ;;
        3) bash "$SCRIPT_DIR/monitor.sh"; pause_screen ;;
        4) bash "$SCRIPT_DIR/log_analyzer.sh"; pause_screen ;;
        5) bash "$SCRIPT_DIR/process_monitor.sh"; pause_screen ;;
        6) echo "Disk utilization and largest project items:"; df -hP "$SCRIPT_DIR"; du -ah "$SCRIPT_DIR" 2>/dev/null | sort -hr | head -n 10; pause_screen ;;
        7) bash "$SCRIPT_DIR/maintenance.sh"; pause_screen ;;
        8) bash "$SCRIPT_DIR/system_report.sh"; pause_screen ;;
        9)
            echo "Available reports:"
            find "$REPORT_DIR" -maxdepth 1 -type f -printf '%f\n' | sort
            read -r -p "Enter report filename to view (or press Enter to return): " report_name
            if [[ -n "$report_name" && -f "$REPORT_DIR/$report_name" ]]; then
                less "$REPORT_DIR/$report_name" 2>/dev/null || cat "$REPORT_DIR/$report_name"
            elif [[ -n "$report_name" ]]; then
                echo "Report not found."
            fi
            pause_screen
            ;;
        0) echo "Thank you for using Linux Administration Toolkit."; exit 0 ;;
        *) echo "Invalid choice. Please select a listed option."; sleep 1 ;;
    esac
done
