#!/usr/bin/env bash
# Run chezmoi against a throwaway home under `.sandbox/`.
# Usage: scripts/sandbox.sh <chezmoi command> [args...]
#   scripts/sandbox.sh managed
#   scripts/sandbox.sh apply -v
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
sandbox="$root/.sandbox"
mkdir -p "$sandbox/home"

chezmoi=(
    chezmoi
    --source "$root"
    --destination "$sandbox/home"
    --config "$sandbox/chezmoi.toml"
    --persistent-state "$sandbox/state.boltdb"
    --cache "$sandbox/cache"
)

# create the sandbox config
[[ -f "$sandbox/chezmoi.toml" ]] || "${chezmoi[@]}" init --promptDefaults

# scripts never run in the sandbox
case "${1:-}" in
    apply | diff | verify | status)
        set -- "$1" --exclude=scripts "${@:2}"
        ;;
esac

exec "${chezmoi[@]}" "$@"
