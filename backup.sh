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
    local dest="$DEFAULT_DEST"
    local keep="$DEFAULT_KEEP"
    local src opt

    while getopts ":d:k:h" opt; do
        case "$opt" in
            d) dest="$OPTARG" ;;
            k) keep="$OPTARG" ;;
            h) usage; exit 0 ;;
            :) die 2 "option -$OPTARG needs a value" ;;
            \?) die 2 "unknown option -$OPTARG" ;;
        esac
    done
    shift $((OPTIND - 1))

    src="$1"

    if [[ -z "$src" ]]; then
        usage >&2
        die 2 "missing SOURCE folder"
    fi

    if [[ ! -d "$src" ]]; then
        die 2 "'$src' is not a folder or does not exist"
    fi

    if ! [[ "$keep" =~ ^[1-9][0-9]*$ ]]; then
        die 2 "KEEP must be a positive whole number, got '$keep'"
    fi

    echo "SOURCE: '$src'"
    echo "DEST: '$dest'"
    echo "KEEP: '$keep'"
}

main "$@"