#!/bin/sh
set -eu
# Script to host a simple copy of TherapyWebLog for offline local use.
PORT=9999
WEBROOT=/tmp
# Download the page and its local JavaScript dependency
mkdir -p "$WEBROOT/public"
curl -fsSL \
  https://raw.githubusercontent.com/bjamesv/TherapyWebLog/refs/heads/main/ledger.html \
  -o "$WEBROOT/ledger.html"
curl -fsSL \
  https://raw.githubusercontent.com/bjamesv/TherapyWebLog/refs/heads/main/public/qrcode.min.js \
  -o "$WEBROOT/public/qrcode.min.js"
# Serve
python3 -m http.server "$PORT" \
  --bind 0.0.0.0 \
  --directory "$WEBROOT"
