#!/usr/bin/env bash
set -euo pipefail
ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT_DIR"

echo "[1] Verify server certificate chain"
openssl verify -CAfile pki/certs/root.cert.pem pki/certs/server.cert.pem

echo "[2] Verify Alice user certificate chain"
openssl verify -CAfile pki/certs/root.cert.pem pki/certs/alice.cert.pem

echo "[3] Verify Alice with CRL check"
openssl verify -crl_check \
  -CAfile pki/certs/root.cert.pem \
  -CRLfile pki/crl/root.crl.pem \
  pki/certs/alice.cert.pem
