#!/bin/sh
set -eu

CERT_DIR="/certs"
TLS_CRT="${CERT_DIR}/tls.crt"
TLS_KEY="${CERT_DIR}/tls.key"
FINGERPRINT_FILE="/config/server-fingerprint.txt"

if ! command -v openssl >/dev/null 2>&1; then
  echo "Installing openssl..."
  apk add --no-cache openssl >/dev/null
fi

if [ -f "$TLS_CRT" ] && [ -f "$TLS_KEY" ]; then
  echo "TLS certs already exist, skipping generation."
else
  echo "Generating TLS certs..."
  openssl req -x509 -nodes -days 3650 -newkey rsa:2048 \
    -keyout "$TLS_KEY" \
    -out "$TLS_CRT" \
    -subj "/CN=kopia-server-$SERVER_NAME"
  chmod 600 "$TLS_KEY" "$TLS_CRT"
  echo "TLS certs generated."
fi

mkdir -p "$(dirname "$FINGERPRINT_FILE")"
openssl x509 -in "$TLS_CRT" -noout -fingerprint -sha256 \
  | sed 's/^.*=//' \
  | tr -d ':' \
  | tr 'A-Z' 'a-z' > "$FINGERPRINT_FILE"
chmod 644 "$FINGERPRINT_FILE"
echo "Server fingerprint written to $FINGERPRINT_FILE"
