#!/bin/sh
set -eu

cd "$(dirname "$0")/.."
exec docker compose -f docker-compose.init.yml up --exit-code-from init-repository init-repository --remove-orphans
