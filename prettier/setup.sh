#!/bin/sh
set -eu
export HOME="${HOME:-/root}"
if ! command -v node >/dev/null 2>&1 || ! command -v npm >/dev/null 2>&1; then
  if command -v apt-get >/dev/null 2>&1; then
    apt-get update -y
    apt-get install -y nodejs npm
  else
    echo "Node.js aur npm pehle install karein." >&2
    exit 1
  fi
fi
npm config set registry https://registry.npmjs.org/
npm install -g prettier@3 --no-audit --no-fund
prettier --version
