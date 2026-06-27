#!/usr/bin/env bash
set -euo pipefail
ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT_DIR"

echo "[1] Revoke Alice certificate"
openssl ca -config pki.cnf -revoke pki/certs/alice.cert.pem

echo "[2] Regenerate CRL"
openssl ca -config pki.cnf -gencrl -out pki/crl/root.crl.pem
cp pki/crl/root.crl.pem docs/crl/root.crl.pem
cp pki/index.txt docs/ca-database.txt

echo "[3] Verify Alice with CRL check. It should fail after revocation."
set +e
openssl verify -crl_check \
  -CAfile pki/certs/root.cert.pem \
  -CRLfile pki/crl/root.crl.pem \
  pki/certs/alice.cert.pem
set -e

echo "If you saw 'certificate revoked', the revocation demo is successful."
