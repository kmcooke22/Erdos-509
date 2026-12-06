#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")"
export LEAN_PATH="$PWD/olean${LEAN_PATH:+:$LEAN_PATH}"
for m in "$@"; do
  mkdir -p "$(dirname "olean/$m.olean")" "$(dirname "logs/$m.log")"
  lean -j 1 --root="$PWD" -o "olean/$m.tmp.olean" "$m.lean" >"logs/$m.log" 2>&1 ||
    { cat "logs/$m.log"; exit 1; }
  if grep -Eq 'error[:(]|sorryAx|Lean\.ofReduceBool|declaration uses .sorry.' "logs/$m.log"; then
    cat "logs/$m.log"; exit 1
  fi
  mv "olean/$m.tmp.olean" "olean/$m.olean"
  cat "logs/$m.log"
done
