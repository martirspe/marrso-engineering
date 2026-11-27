#!/usr/bin/env bash
# Example interface only. Adapt and test actions before enabling them.
set -euo pipefail
case "${1:-}" in
  -h|--help) echo 'Usage: bash scripts/deploy.sh <check|first|update|status|logs>' ;;
  check|first|update|status|logs)
    [[ $# -eq 1 ]] || { echo 'Unexpected argument' >&2; exit 2; }
    echo "Action $1 is not implemented for this project." >&2
    exit 2 ;;
  *) echo 'Usage: bash scripts/deploy.sh <check|first|update|status|logs>' >&2; exit 2 ;;
esac