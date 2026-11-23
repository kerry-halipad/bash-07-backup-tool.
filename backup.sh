#!/bin/bash

# ---- settings ----
DEFAULT_DEST="$HOME/backups"
DEFAULT_KEEP=5

usage() {
    
echo "usage: backup.sh [-d DEST] [-k KEEP] SOURCE"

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