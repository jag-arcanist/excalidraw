#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
cd "$repo_root"

test -f .arcanist.json
test -f ARCANIST.md
test -f .arcanist/docker-compose.yml
test -x .arcanist/setup.sh

node <<'EOF'
const fs = require("fs");

const config = JSON.parse(fs.readFileSync(".arcanist.json", "utf8"));
const topLevelKeys = Object.keys(config).sort().join(",");
if (topLevelKeys !== "appRuntime,verify") {
  throw new Error(`unexpected top-level keys: ${topLevelKeys}`);
}
if (config.appRuntime?.kind !== "web" || config.appRuntime?.runner !== "docker") {
  throw new Error("appRuntime.kind/runner must be web/docker");
}
if (config.appRuntime?.entry?.type !== "compose") {
  throw new Error("appRuntime.entry.type must be compose");
}
if (!Array.isArray(config.verify?.test?.rules) || config.verify.test.rules.length < 1) {
  throw new Error("verify.test.rules must be present");
}
EOF

docker compose -f .arcanist/docker-compose.yml config >/dev/null
rg -n "^# ARCANIST\\.md$|^## " ARCANIST.md >/dev/null
