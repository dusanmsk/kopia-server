#!/bin/sh
set -eu

CONFIG_FILE="data/config/repository.config"
TLS_CERT_FILE="data/certs/tls.crt"
TLS_KEY_FILE="data/certs/tls.key"

if [ ! -f "$CONFIG_FILE" ] || [ ! -f "$TLS_CERT_FILE" ] || [ ! -f "$TLS_KEY_FILE" ]; then
	echo "Init artifacts missing, run ./scripts/init.sh first..."
	exit 1
fi

docker compose -f docker-compose.run.yml down --remove-orphans
echo "\n\n---------------------------------\nKopia server fingerprint:\n"
cat data/config/server-fingerprint.txt
echo "\n---------------------------------\n\n"
docker compose -f docker-compose.run.yml up
