#!/usr/bin/env bash
# Frontend lint: eslint via `pnpm run lint` (mirrors ci-frontend.yml "lint").
set -euo pipefail

export COREPACK_ENABLE_DOWNLOAD_PROMPT=0
corepack enable

cd src-ui
pnpm config set store-dir /workdir/.pnpm-store
pnpm install --frozen-lockfile
pnpm run lint
