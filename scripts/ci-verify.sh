#!/usr/bin/env bash
# Run in a disposable development checkout. No deployment.
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."
for script in scripts/*.sh; do bash -n "$script"; done
python3 -m py_compile scripts/feel-bridge.py scripts/fel-bridge.py
rendered=$(mktemp)
trap 'rm -f "$rendered"' EXIT
bash scripts/render-patch.sh "$rendered"
test -s "$rendered"
if grep -q '__DMS_INSTITUTE_AI__' "$rendered"; then echo 'Unexpanded patch placeholder' >&2; exit 1; fi
