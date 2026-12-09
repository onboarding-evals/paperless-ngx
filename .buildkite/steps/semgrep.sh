#!/usr/bin/env bash
# Static analysis (rank 7): Semgrep CE (mirrors ci-static-analysis.yml "semgrep").
# Runs the scan only; the SARIF upload to GitHub code scanning is intentionally dropped.
set -euo pipefail

semgrep scan --config auto --metrics=off
