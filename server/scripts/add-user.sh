#!/bin/sh
set -eu

cd "$(dirname "$0")/.."

if [ "$#" -ne 2 ]; then
  echo "Usage: ./scripts/add-user.sh <username@hostname> <user-password>"
  exit 1
fi

NEW_USER="$1"
NEW_PASSWORD="$2"

if ! printf '%s' "$NEW_USER" | grep -Eq '^[a-z0-9._-]+@[a-z0-9._-]+$'; then
  echo "Invalid username format. Use lowercase user@hostname (e.g. backup@kopia-server)."
  exit 1
fi

set -a
. ./.env
set +a

if [ -z "${KOPIA_PASSWORD:-}" ] || [ -z "${KOPIA_CONFIG_FILE:-}" ]; then
  echo "Missing KOPIA_PASSWORD or KOPIA_CONFIG_FILE in .env"
  exit 1
fi

if ! docker compose -f docker-compose.run.yml ps --status running --services | grep -qx kopia; then
  echo "Kopia service is not running. Start it first with ./scripts/run.sh"
  exit 1
fi

if docker compose -f docker-compose.run.yml exec -T kopia kopia server users info "$NEW_USER" --config-file="$KOPIA_CONFIG_FILE" --password="$KOPIA_PASSWORD" >/dev/null 2>&1; then
  echo "User '$NEW_USER' already exists, skipping."
  exit 0
fi

docker compose -f docker-compose.run.yml exec -T kopia \
  kopia server users add "$NEW_USER" \
  --user-password="$NEW_PASSWORD" \
  --config-file="$KOPIA_CONFIG_FILE" \
  --password="$KOPIA_PASSWORD"

echo "User '$NEW_USER' created successfully."
