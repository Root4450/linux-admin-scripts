#!/usr/bin/env bash
# Usage: backup.sh SOURCE_DIR DEST_DIR [KEEP]
set -euo pipefail
[[ $# -ge 2 ]] || { echo "Usage: $0 SOURCE_DIR DEST_DIR [KEEP]" >&2; exit 1; }
src=$(realpath "$1"); keep=${3:-7}
[[ -d $src ]] || { echo "Source is not a directory: $src" >&2; exit 1; }
[[ $keep =~ ^[1-9][0-9]*$ ]] || { echo "KEEP must be a positive number" >&2; exit 1; }
mkdir -p "$2"; dest=$(realpath "$2")
[[ $dest/ != "${src%/}"/* ]] || { echo "DEST must be outside SOURCE" >&2; exit 1; }
name=$(basename "$src")
file="$dest/${name}_$(date +%Y%m%d_%H%M%S).tar.gz"
tar -czf "$file" -C "$(dirname "$src")" "$name"
tar -tzf "$file" >/dev/null
echo "Backup created: $file"
# delete the oldest archives beyond KEEP
ls -1 "$dest/${name}"_????????_??????.tar.gz | sort -r | tail -n +$((keep + 1)) | xargs -r -d '\n' rm --
