#!/usr/bin/env bash
set -euo pipefail

URL="http://127.0.0.1:8000"

STATUS=$(curl -s -o /dev/null -w "%{http_code}" --connect-timeout 3 "$URL" || true)

if [[ "$STATUS" == "200" ]]; then
    echo "Healthy (200)"
    exit 0
else
    echo "Unhealthy (${STATUS:-curl failed})"
    exit 1
fi
