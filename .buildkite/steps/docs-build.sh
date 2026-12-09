#!/usr/bin/env bash
# Documentation build (mirrors ci-docs.yml "build"): builds the docs site with zensical.
# The GitHub Pages upload/deploy is intentionally dropped.
set -euo pipefail

export UV_LINK_MODE=copy
export UV_CACHE_DIR=/workdir/.uv-cache

pip install --no-cache-dir --root-user-action=ignore "uv>=0.13,<0.14"

uv sync --python 3.12 --dev --frozen
uv run --python 3.12 --dev --frozen zensical build --clean
