#!/usr/bin/env bash
# Repo-wide lint/format hooks via prek (mirrors ci-lint.yml, which runs j178/prek-action).
# prek provisions each hook's own environment (ruff, prettier, codespell, shellcheck,
# hadolint, beautysh, yamlfmt, pyproject-fmt, and the pre-commit-hooks checks).
set -euo pipefail

git config --global --add safe.directory /workdir || true

pip install --no-cache-dir --root-user-action=ignore prek

prek run --all-files --show-diff-on-failure --color always
