#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

if [ -f "$HOME/.config/ymu/amo.env" ]; then
  set -a
  # shellcheck disable=SC1090
  . "$HOME/.config/ymu/amo.env"
  set +a
fi

: "${WEB_EXT_API_KEY:?Set WEB_EXT_API_KEY (AMO API key)}"
: "${WEB_EXT_API_SECRET:?Set WEB_EXT_API_SECRET (AMO API secret)}"

npx web-ext sign \
  --source-dir extension \
  --artifacts-dir dist \
  --channel=unlisted
