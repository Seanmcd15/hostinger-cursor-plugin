#!/usr/bin/env bash
# Cloud Agent install step for the Hostinger Cursor plugin.
#
# This repository has no package manifest: its development workflow is a set of
# Node scripts (see README "Development") plus a shellcheck lint of the commit
# hook, mirroring .github/workflows/ci.yml. Node 22 is already present in the
# base image, so the only missing toolchain is shellcheck.
#
# Idempotent: it no-ops when shellcheck is already installed.
set -euo pipefail

echo "node $(node --version), npm $(npm --version)"

if command -v shellcheck >/dev/null 2>&1; then
  echo "shellcheck already present: $(shellcheck --version | awk '/version:/ {print $2}')"
  exit 0
fi

echo "Installing shellcheck..."
if command -v sudo >/dev/null 2>&1; then
  sudo apt-get update
  sudo apt-get install -y shellcheck
else
  apt-get update
  apt-get install -y shellcheck
fi

echo "shellcheck installed: $(shellcheck --version | awk '/version:/ {print $2}')"
