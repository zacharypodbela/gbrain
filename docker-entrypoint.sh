#!/bin/sh
set -eu

mkdir -p "${GBRAIN_HOME:-/tmp/gbrain}"

# Ensure Postgres schema & migrations are up to date (idempotent).
bun run src/cli.ts init --migrate-only

exec bun run src/cli.ts serve --http \
  --bind 0.0.0.0 \
  --port "${PORT:-3131}" \
  --public-url "${GBRAIN_PUBLIC_URL:-https://zach-gbrain.fly.dev}" \
  --enable-dcr \
  --suppress-bootstrap-token
