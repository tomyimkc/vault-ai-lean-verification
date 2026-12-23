#!/bin/sh
# Re-check every theorem in HokmaSample.lean with the Lean kernel.
# Usage: sh check.sh            (uses `lean` from PATH)
#        LEAN=/path/to/lean sh check.sh
set -eu
cd "$(dirname "$0")"
LEAN="${LEAN:-lean}"
if ! command -v "$LEAN" >/dev/null 2>&1; then
  echo "lean not found. Install Lean 4.36.0 (see TOOLCHAIN.md) or set LEAN=/path/to/lean." >&2
  exit 2
fi
"$LEAN" --version
# -DwarningAsError=true makes any use of `sorry` fail the check.
if "$LEAN" -DwarningAsError=true HokmaSample.lean; then
  echo "OK: every theorem in HokmaSample.lean was checked by the Lean kernel; no sorry."
else
  echo "FAILED: the kernel did not accept HokmaSample.lean." >&2
  exit 1
fi
