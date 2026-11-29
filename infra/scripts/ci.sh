#!/usr/bin/env bash
set -euo pipefail
ROOT="${CI_PROJECT_DIR:-$(git rev-parse --show-toplevel)}"
cd "$ROOT"
"$ROOT/infra/scripts/ci/validate-repo.sh" --root "$ROOT"
"$ROOT/infra/scripts/ci/check-size.sh" --root "$ROOT"
make clean >/dev/null 2>&1 || true
make test
make all
[[ "$(./build/app)" == "5" ]]
for f in infra/scripts/*.sh; do bash -n "$f"; done
echo "c checks ok"
