#!/usr/bin/env bash
# Fail if any MATLAB function in src/ has no help text on its second line.
status=0
for f in src/*.m; do
  if ! sed -n 2p "$f" | grep -q '^%'; then
    echo "Missing help text: $f"
    status=1
  fi
done
exit $status
