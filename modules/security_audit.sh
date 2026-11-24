#!/bin/bash

set -euo pipefail

BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$BASE_DIR/config/toolkit.conf"

mkdir -p "$(dirname "$LOG_FILE")"

log_message() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') | $1" >> "$LOG_FILE"
}

echo "======================================"
echo "       SECURITY AUDIT"
echo "======================================"

echo
echo "1. OPEN NETWORK PORTS"
echo "--------------------------------------"

if command -v ss >/dev/null 2>&1; then
    sudo ss -tulnp
else
    echo "ss command is not available."
fi

echo
echo "2. FIREWALL STATUS"
echo "--------------------------------------"

if command -v ufw >/dev/null 2>&1; then
    sudo ufw status
else
    echo "UFW is not installed."
fi

echo
echo "3. FAILED SSH LOGIN ATTEMPTS"
echo "--------------------------------------"

AUTH_LOG="/var/log/auth.log"

if [ -f "$AUTH_LOG" ]; then
    sudo grep -i "failed password" "$AUTH_LOG" | tail -n 20
else
    echo "/var/log/auth.log not found."

    echo
    echo "Checking journalctl..."

    sudo journalctl -u ssh --no-pager 2>/dev/null \
        | grep -i "failed" \
        | tail -n 20 || true
fi

echo
echo "4. SECURITY AUDIT SUMMARY"
echo "--------------------------------------"

echo "Open ports checked."
echo "Firewall status checked."
echo "SSH authentication logs checked."

log_message "Security audit completed successfully."

echo
echo "Security audit completed."
