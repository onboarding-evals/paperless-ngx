#!/usr/bin/env bash
# Runs inside python:3.12-trixie (host network). Installs the system packages and uv
# version the project pins, then runs pytest as a non-root user (the suite is run as a
# normal user in the project's CI). PAPERLESS_CI_TEST=1 enables the live service tests.
set -euo pipefail

# fonts-liberation provides the default thumbnail font the text parser renders with
# (GitHub's runner image already ships Liberation fonts; this minimal image does not).
FONT_PATH="/usr/share/fonts/truetype/liberation/LiberationSerif-Regular.ttf"

export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y --no-install-recommends \
	unpaper tesseract-ocr ghostscript poppler-utils qpdf fonts-liberation

pip install --no-cache-dir --root-user-action=ignore "uv>=0.13,<0.14"

useradd -m -u 1001 ciuser
chown -R ciuser:ciuser /workdir

runuser -u ciuser -- env \
	HOME=/home/ciuser \
	UV_LINK_MODE=copy \
	UV_CACHE_DIR=/workdir/.uv-cache \
	PAPERLESS_CI_TEST=1 \
	PAPERLESS_THUMBNAIL_FONT_NAME="${FONT_PATH}" \
bash -euo pipefail -c '
    cd /workdir
    uv sync --python 3.12 --group testing --frozen
    uv run --python 3.12 --dev --frozen pytest
  '
