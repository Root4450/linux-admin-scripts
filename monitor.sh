#!/usr/bin/env bash
# Usage: monitor.sh [DISK_LIMIT_%] [RAM_LIMIT_%]
set -euo pipefail
disk_limit=${1:-85}; ram_limit=${2:-90}; status=0
disk=$(df -P / | awk 'NR==2 {print $5+0}')
ram=$(free | awk '/^Mem:/ {printf "%d", ($2-$7)*100/$2}')
echo "$(date '+%F %T') disk=${disk}% ram=${ram}% load=$(cut -d' ' -f1 /proc/loadavg)"
(( disk < disk_limit )) || { echo "WARNING: disk usage high"; status=2; }
(( ram < ram_limit ))  || { echo "WARNING: RAM usage high"; status=2; }
exit $status
