#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "${REPO_DIR}"

echo "=== Running antigravity-tiered-router unit tests ==="
python3 -m unittest discover -s submodules/antigravity-tiered-router/tests -v

echo "=== Running antigravity-efficiency-router unit tests ==="
python3 -m unittest discover -s submodules/antigravity-efficiency-router/tests -v

echo "=== Running environment healthcheck ==="
bash ./healthcheck.sh
