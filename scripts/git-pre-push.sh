#!/usr/bin/env bash
set -euo pipefail

# Git pre-push hook: validate unit tests and environment healthcheck before pushing.
REPO_DIR="$(git rev-parse --show-toplevel)"
exec bash "${REPO_DIR}/scripts/test_all.sh"
