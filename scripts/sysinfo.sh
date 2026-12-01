#!/usr/bin/env bash
set -euo pipefail

echo "===== SYSTEM INFORMATION ====="

echo
echo "Current user:"
whoami

echo
echo "Effective User ID:"
id -u

echo
echo "Hostname:"
hostname

echo
echo "Kernel release:"
uname -r

echo
echo "Current date (ISO-8601 UTC):"
date -u +"%Y-%m-%dT%H:%M:%SZ"

echo
echo "Disk usage:"
df -h /

echo
echo "Memory usage:"
free -h

echo
echo "Docker daemon status:"
if ! command -v docker >/dev/null 2>&1; then
    echo "Docker CLI is not installed"
elif docker info >/dev/null 2>&1; then
    echo "Docker daemon is running"
else
    echo "Docker daemon is unavailable"
fi

echo
echo "===== END OF REPORT ====="
