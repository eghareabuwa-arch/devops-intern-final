#!/usr/bin/env bash
set -euo pipefail

URL="${1:-http://localhost:8080}"
HEALTH_URL="${URL%/}/healthz"

echo "Checking application health at: $HEALTH_URL"

if HTTP_CODE=$(curl -sS -o /dev/null -w '%{http_code}' \
    --connect-timeout 5 --max-time 10 "$HEALTH_URL"); then
    if [ "$HTTP_CODE" = "200" ]; then
        echo "SUCCESS: Application returned HTTP 200"
        exit 0
    fi

    echo "ERROR: Expected HTTP 200, received HTTP $HTTP_CODE" >&2
else
    echo "ERROR: Unable to connect to $HEALTH_URL" >&2
fi

exit 1
