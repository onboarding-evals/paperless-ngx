#!/usr/bin/env bash
# Static analysis (rank 7): Semgrep CE (mirrors ci-static-analysis.yml "semgrep").
# Runs the scan only; the SARIF upload to GitHub code scanning is intentionally dropped.
set -euo pipefail

# `--config auto` requires metrics to be enabled (it selects rules via the registry);
# this matches how the project runs Semgrep. No source code is uploaded, and the SARIF
# upload to GitHub code scanning is dropped.
semgrep scan --config auto
