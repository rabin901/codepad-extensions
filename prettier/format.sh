#!/bin/sh
# Usage: ./format.sh [files-or-directories...]
set -eu
if ! command -v prettier >/dev/null 2>&1; then
  echo "Prettier installed nahi hai. setup.sh run karein." >&2
  exit 127
fi
if [ "$#" -eq 0 ]; then
  set -- .
fi
exec prettier --write "$@"
