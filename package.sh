#!/bin/bash -e
# Runs the central package.sh from https://github.com/createcandle/addon-releaser
# To customize this addon, add a package.conf file instead of editing this one.
cd "$(dirname "$0")"

if [ -z "$CANDLE_PACKAGE_SCRIPT" ]; then
  # Not started by the release workflow, so download the latest version
  CANDLE_PACKAGE_SCRIPT="$(mktemp)"
  curl -fsSL https://raw.githubusercontent.com/createcandle/addon-releaser/main/package.sh -o "$CANDLE_PACKAGE_SCRIPT"
fi

exec bash "$CANDLE_PACKAGE_SCRIPT" "$@"
