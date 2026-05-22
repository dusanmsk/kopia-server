#!/bin/sh
set -eu

CONFIG_FILE="/app/config/repository.config"
REPOSITORY_PATH="/app/repository"

if [ -z "${KOPIA_PASSWORD:-}" ]; then
  echo "KOPIA_PASSWORD is required."
  exit 1
fi

if [ -f "$CONFIG_FILE" ]; then
  echo "Repository config exists, skipping repository create."
else
  echo "Creating Kopia repository..."
  kopia repository create filesystem \
    --path="$REPOSITORY_PATH" \
    --config-file="$CONFIG_FILE" \
    --password="$KOPIA_PASSWORD"
  echo "Repository created."
fi
