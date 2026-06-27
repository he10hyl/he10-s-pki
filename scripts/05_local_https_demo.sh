#!/usr/bin/env bash
set -euo pipefail
ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT_DIR"

echo "Starting a tiny HTTPS test server on https://localhost:8443"
echo "Open another terminal and run: curl -k https://localhost:8443"
echo "Press Ctrl+C to stop."
openssl s_server -accept 8443 \
  -cert pki/certs/server.cert.pem \
  -key pki/private/server.key.pem \
  -www
