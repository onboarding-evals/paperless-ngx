#!/usr/bin/env bash
# Static analysis (rank 7): zizmor audits the GitHub Actions workflows
# (mirrors ci-static-analysis.yml "zizmor"). Run offline so no GitHub token is needed;
# the SARIF upload to GitHub code scanning is intentionally dropped.
set -euo pipefail

pip install --no-cache-dir --root-user-action=ignore zizmor

zizmor --offline .github/workflows
