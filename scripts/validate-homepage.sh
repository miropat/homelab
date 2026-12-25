#!/usr/bin/env bash
set -euo pipefail

git ls-files -- \
    'stacks/homepage/*.yaml' \
    'stacks/homepage/*.yml'