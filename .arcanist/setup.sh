#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repo_root"

if [ -f node_modules/.yarn-integrity ]; then
  exit 0
fi

yarn install --frozen-lockfile --ignore-scripts --prefer-offline
