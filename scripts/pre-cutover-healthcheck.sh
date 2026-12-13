#!/usr/bin/env bash
set -euo pipefail

ENDPOINT="${1:-http://localhost:8080/health/ready}"
EXPECTED_CODE="${2:-200}"

echo "Probing cutover health endpoint: $ENDPOINT"
STATUS_CODE=$(curl -s -o /dev/null -w "%{http_code}" --max-time 10 "$ENDPOINT" || echo "000")

if [ "$STATUS_CODE" != "$EXPECTED_CODE" ]; then
  echo "[FAIL] Expected HTTP $EXPECTED_CODE from $ENDPOINT, received $STATUS_CODE"
  exit 1
fi

echo "[PASS] Cutover health check succeeded (HTTP $STATUS_CODE)"
