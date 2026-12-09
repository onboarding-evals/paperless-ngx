#!/usr/bin/env bash
# Backend type checking (mirrors ci-backend.yml "typing"): mypy (filtered through its
# baseline) and pyrefly (which reads its baseline from [tool.pyrefly] in pyproject.toml).
# Both pass when no NEW type errors are introduced relative to the committed baselines.
set -eu

export UV_CACHE_DIR=/workdir/.uv-cache
export UV_LINK_MODE=copy
export PAPERLESS_SECRET_KEY="ci-typing-not-a-real-secret"

PYTHON_VERSION="3.12"

# Install uv at the version the project pins (ci-backend.yml DEFAULT_UV_VERSION 0.13.x).
pip install --no-cache-dir --root-user-action=ignore "uv>=0.13,<0.14"

uv sync --python "${PYTHON_VERSION}" --group testing --group typing --frozen
uv pip list

# mypy exits non-zero on any (incl. baselined) error; `mypy-baseline filter` is the
# real gate: it exits 0 only when no new errors exist. Intentionally no pipefail here.
echo "--- mypy (baseline-filtered)"
uv run mypy --show-error-codes --warn-unused-configs src/ | uv run mypy-baseline filter

echo "--- pyrefly (baseline from pyproject.toml)"
uv run pyrefly check src/
