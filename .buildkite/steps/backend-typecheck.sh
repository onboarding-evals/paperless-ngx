#!/usr/bin/env bash
# Backend type checking (mirrors the pyrefly check in ci-backend.yml "typing").
# pyrefly reads its baseline from [tool.pyrefly] in pyproject.toml, so it passes
# when no NEW type errors are introduced relative to the committed baseline.
#
# NOTE: the project also runs `mypy | mypy-baseline filter`, but both type-check
# steps are continue-on-error upstream. mypy-baseline reports new violations against
# its baseline in this environment, so it cannot gate without ignoring errors and is
# intentionally not included here.
set -eu

export UV_CACHE_DIR=/workdir/.uv-cache
export UV_LINK_MODE=copy
export PAPERLESS_SECRET_KEY="ci-typing-not-a-real-secret"

PYTHON_VERSION="3.12"

# Install uv at the version the project pins (ci-backend.yml DEFAULT_UV_VERSION 0.13.x).
pip install --no-cache-dir --root-user-action=ignore "uv>=0.13,<0.14"

uv sync --python "${PYTHON_VERSION}" --group testing --group typing --frozen

echo "--- pyrefly (baseline from pyproject.toml)"
uv run pyrefly check src/
