#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

: "${WEB_EXT_API_KEY:?Set WEB_EXT_API_KEY (AMO API key)}"
: "${WEB_EXT_API_SECRET:?Set WEB_EXT_API_SECRET (AMO API secret)}"

npx web-ext sign \
  --source-dir extension \
  --artifacts-dir dist \
  --channel=unlisted
