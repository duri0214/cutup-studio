#!/usr/bin/env bash
set -euo pipefail

source_file="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/common-agents.md"
destination="${1:-${HOME}/.codex/AGENTS.md}"
state="${destination}.common-sync"
desired=$(sha256sum -- "$source_file" | awk '{print toupper($1)}')
if [[ -f "$destination" ]]; then
    current=$(sha256sum -- "$destination" | awk '{print toupper($1)}')
    if [[ "$current" == "$desired" ]]; then
        printf '%s\n' "$current" > "$state"
        printf 'Already synchronized: %s\n' "$destination"
        exit 0
    fi
    if [[ ! -f "$state" ]] || [[ "$(tr -d '\r\n' < "$state")" != "$current" ]]; then
        printf 'Destination has local changes; merge manually: %s\n' "$destination" >&2
        exit 1
    fi
fi
mkdir -p -- "$(dirname -- "$destination")"
cp -- "$source_file" "$destination"
printf '%s\n' "$desired" > "$state"
printf 'Synchronized: %s\n' "$destination"