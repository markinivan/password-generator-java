#!/usr/bin/env bash
set -euo pipefail

IMAGE="${1:?Usage: e2e.sh <image>}"
NAME="e2e-pg-$$"
PORT="${E2E_PORT:-18080}"

cleanup() { docker rm -f "$NAME" >/dev/null 2>&1 || true; }
trap cleanup EXIT

echo "=== Starting container: $IMAGE ==="
docker run -d --name "$NAME" -p "${PORT}:8080" "$IMAGE"

echo "=== Waiting for /health ==="
for i in $(seq 1 30); do
    if curl -sf "http://localhost:${PORT}/health" >/dev/null; then
        echo "  healthy after ${i}s"
        break
    fi
    sleep 1
    if [ "$i" -eq 30 ]; then
        echo "ERROR: container did not become healthy"
        docker logs "$NAME" || true
        exit 1
    fi
done

echo "=== Test /health ==="
curl -sf "http://localhost:${PORT}/health"
echo

echo "=== Test /generate?len=16 ==="
P16=$(curl -sf "http://localhost:${PORT}/generate?len=16")
echo "  result: $P16 (len=${#P16})"
[ "${#P16}" -eq 16 ] || { echo "FAIL: expected 16 chars"; exit 1; }

echo "=== Test /generate?len=32 ==="
P32=$(curl -sf "http://localhost:${PORT}/generate?len=32")
echo "  result: $P32 (len=${#P32})"
[ "${#P32}" -eq 32 ] || { echo "FAIL: expected 32 chars"; exit 1; }

echo "=== Test randomness ==="
[ "$P16" != "$P32" ] || { echo "FAIL: passwords are identical"; exit 1; }
echo "  OK"

echo "=== Test invalid length (expect 400) ==="
CODE=$(curl -s -o /dev/null -w "%{http_code}" "http://localhost:${PORT}/generate?len=3")
[ "$CODE" = "400" ] || { echo "FAIL: expected 400, got $CODE"; exit 1; }
echo "  OK"

echo "=== E2E PASSED ==="