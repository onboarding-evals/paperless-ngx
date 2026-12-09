#!/usr/bin/env bash
# Frontend build: production Angular build (mirrors ci-frontend.yml "frontend-build").
# The Angular compiler type-checks the TypeScript as part of this build.
set -euo pipefail

export COREPACK_ENABLE_DOWNLOAD_PROMPT=0
corepack enable

cd src-ui
pnpm config set store-dir /workdir/.pnpm-store
pnpm install --frozen-lockfile
pnpm run build --configuration=production
