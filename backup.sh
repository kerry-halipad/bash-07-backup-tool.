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

create_backup() {
    local src="$1"
    local dest="$2"
    local name timestamp archive

    name="$(basename "$src")"
    timestamp="$(date +%Y%m%d-%H%M%S)"
    archive="$dest/$name-$timestamp.tar.gz"

    mkdir -p "$dest" || die 1 "cannot create folder '$dest'"

    tar -czf "$archive" -C "$(dirname "$src")" "$name" || die 1 "backup of '$src' failed"

    echo "Backup created: $archive"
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
        src="$(cd "$src" && pwd)"

        create_backup "$src" "$dest"

        rotate_backups "$dest" "$(basename "$src")" "$keep"

    rotate_backups() {
        local dest="$1"
        local name="$2"
        local keep="$3"
        local files=()
        local count i

        shopt -s nullglob
        files=("$dest/$name"-[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]-[0-9][0-9][0-9][0-9][0-9][0-9].tar.gz)
        shopt -u nullglob

        count="${#files[@]}"
        for ((i = 0; i < count - keep; i++)); do
            rm -f -- "${files[i]}"
    done
}

}

main "$@"