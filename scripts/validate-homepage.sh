#!/usr/bin/env bash
set -euo pipefail

mapfile -d '' -t homepage_files < <(
    git ls-files -z -- \
        'stacks/homepage/config/*.yaml' \
        'stacks/homepage/config/*.yml'
)
if (( ${#homepage_files[@]} == 0 )); then
    echo "No Homepage configuration files found." >&2
    exit 1
fi

echo "Found ${#homepage_files[@]} Homepage configuration files."

echo "Validating Homepage configuration files..."

yamllint -c .yamllint "${homepage_files[@]}"

echo "All Homepage configuration files are valid."