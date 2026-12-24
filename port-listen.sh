#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "Usage: bash port-listen.sh"
  echo "Inspect listening TCP/UDP ports using ss, lsof, or netstat fallbacks."
}

if [[ "${1:-}" == "--help" || "${1:-}" == "-h" ]]; then usage; exit 0; fi

if command -v ss >/dev/null 2>&1; then
  ss -tulnp
elif command -v lsof >/dev/null 2>&1; then
  lsof -i -P -n | grep LISTEN
elif command -v netstat >/dev/null 2>&1; then
  netstat -tulnp
else
  echo "Error: none of ss, lsof, or netstat found." >&2
  exit 1
fi
