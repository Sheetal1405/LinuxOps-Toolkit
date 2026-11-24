#!/bin/bash

set -euo pipefail

BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$BASE_DIR/config/toolkit.conf"

mkdir -p "$(dirname "$LOG_FILE")"

log_message() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') | $1" >> "$LOG_FILE"
}

echo "======================================"
echo "       USER MANAGEMENT"
echo "======================================"

echo
echo "Current Users:"
cut -d: -f1 /etc/passwd

echo
echo "Users with password aging information:"

while IFS=: read -r username _ uid gid gecos home shell
do
    if [ "$uid" -ge 1000 ] && [ "$uid" -lt 60000 ]; then
        echo
        echo "User: $username"
        sudo chage -l "$username" 2>/dev/null | grep -E \
        "Last password change|Password expires|Password inactive"
    fi
done < /etc/passwd

echo
echo "Available Groups:"
cut -d: -f1 /etc/group | head -n 20

echo
echo "User management audit completed."

log_message "User management audit completed successfully."
