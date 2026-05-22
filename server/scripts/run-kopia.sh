#!/bin/sh
set -eu

CONFIG_FILE="/app/config/repository.config"
TLS_CRT="/app/certs/tls.crt"
TLS_KEY="/app/certs/tls.key"
ADDRESS="0.0.0.0:51515"


exec kopia server start \
  --config-file="$CONFIG_FILE" \
  --tls-cert-file="$TLS_CRT" \
  --tls-key-file="$TLS_KEY" \
  --address="$ADDRESS"
