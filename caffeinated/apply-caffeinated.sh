#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PATCH_FILE="${SCRIPT_DIR}/liquid-glass.patch"

if [[ ! -f "$PATCH_FILE" ]]; then
  echo "::error::Missing patch file: $PATCH_FILE" >&2
  exit 1
fi

echo "Applying Caffeinated (Liquid Glass) UI patch..."
if ! git apply --check "$PATCH_FILE"; then
  echo "::error::caffeinated/liquid-glass.patch failed to apply cleanly against this upstream revision! Please rebase/update caffeinated/liquid-glass.patch." >&2
  exit 1
fi

git apply "$PATCH_FILE"
echo "Caffeinated (Liquid Glass) UI patch applied successfully."
