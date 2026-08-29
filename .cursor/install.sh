#!/usr/bin/env bash
# Local/Cloud-Agent equivalent of the dashboard-managed install command.
#
# This repository has no package manifest: its development workflow is a set of
# Node scripts (see README "Development") plus a shellcheck lint of the commit
# hook, mirroring .github/workflows/ci.yml. Node 22 is already present in the
# base image, so the only missing toolchain is shellcheck.
#
# Cloud Agent environments for this repo are dashboard-managed (not a committed
# .cursor/environment.json, which would override the dashboard). Keep this
# script in sync with that install command.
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
