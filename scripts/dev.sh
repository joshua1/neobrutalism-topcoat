#!/usr/bin/env bash
# Runs the docs site with live reload (`topcoat dev` in site/) under varlock,
# which validates the variables declared in .env.schema (HOST, PORT, ...) and
# injects them from .env.schema, .env.local and the shell.
#
# Usage: scripts/dev.sh [topcoat dev options, e.g. --release]
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT/site"
exec varlock run --path "$ROOT/" -- topcoat dev "$@"
