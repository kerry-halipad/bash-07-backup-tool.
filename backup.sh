#!/bin/bash

# ---- settings ----
DEFAULT_DEST="$HOME/backups"
DEFAULT_KEEP=5

usage() {

    cat <<EOF
Usage: $(basename "$0") [-d DEST] [-k KEEP] SOURCE

Options:
  -d DEST   where to store backups (default: $DEFAULT_DEST)
  -k KEEP   how many backups to keep (default: $DEFAULT_KEEP)
  -h        show this help
EOF
}

die() {
    local code="$1"
    shift
    echo "Error: $*" >&2
    exit "$code"
}
main() {
    usage
}

main "$@"