#!/usr/bin/env bash
set -euo pipefail
ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT_DIR"

mkdir -p demo
printf "Hello, this message is signed by Alice.\n" > demo/message.txt

openssl dgst -sha256 \
  -sign pki/private/alice.key.pem \
  -out demo/message.sig \
  demo/message.txt

openssl x509 -in pki/certs/alice.cert.pem -pubkey -noout > demo/alice.pub.pem

openssl dgst -sha256 \
  -verify demo/alice.pub.pem \
  -signature demo/message.sig \
  demo/message.txt

echo "Signature demo finished. You should see: Verified OK"
echo "Now change demo/message.txt and run this script's verify command again to show verification failure."
