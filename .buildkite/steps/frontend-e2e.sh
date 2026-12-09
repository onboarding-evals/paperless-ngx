#!/usr/bin/env bash
# End-to-end browser tests (rank 5): Playwright (mirrors ci-frontend.yml "e2e-tests").
# Runs in the pinned Playwright image (Chromium preinstalled). Playwright's webServer
# config starts the disposable Django backend and `ng serve`, then runs the suite.
set -euo pipefail

export CI=true
export COREPACK_ENABLE_DOWNLOAD_PROMPT=0
export PLAYWRIGHT_BROWSERS_PATH=/ms-playwright
export PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD=1
export UV_LINK_MODE=copy
export UV_CACHE_DIR=/workdir/.uv-cache

export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y --no-install-recommends libmagic1

# uv + backend dependencies for the disposable e2e backend. The Playwright image has no
# pip, so install uv with its standalone installer (uv then provides Python 3.12 itself).
export UV_INSTALL_DIR="/usr/local/bin"
curl -LsSf https://astral.sh/uv/install.sh | sh
uv sync --python 3.12 --no-dev --frozen

# Frontend dependencies. The Playwright image's Node has no corepack shim, so install the
# pinned pnpm with npm directly.
npm install -g pnpm@11.15.1
cd src-ui
pnpm install --frozen-lockfile
pnpm exec playwright test
