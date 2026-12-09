#!/usr/bin/env bash
# Frontend unit tests: Jest via `pnpm run test` (mirrors ci-frontend.yml "unit-tests").
# CI runs this sharded 4x; here it runs as one job on a single Node version.
set -euo pipefail

export COREPACK_ENABLE_DOWNLOAD_PROMPT=0
corepack enable

cd src-ui
pnpm config set store-dir /workdir/.pnpm-store
pnpm install --frozen-lockfile
pnpm run test --max-workers=2
