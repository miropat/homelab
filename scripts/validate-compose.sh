#!/usr/bin/env bash
set -euo pipefail

found_compose_file=false

while IFS= read -r -d '' compose_file; do
  found_compose_file=true

  stack_dir="$(dirname "$compose_file")"
  env_args=()
  temporary_env_file=""

  if [[ -f "$stack_dir/.env.example" ]]; then
    temporary_env_file="$(mktemp)"
    cp "$stack_dir/.env.example" "$temporary_env_file"
    env_args=(--env-file "$temporary_env_file")
  fi

  echo "Validating: $compose_file"

  docker compose \
    "${env_args[@]}" \
    -f "$compose_file" \
    config \
    >/dev/null

  if [[ -n "$temporary_env_file" ]]; then
    rm -f "$temporary_env_file"
  fi
done < <(
  find stacks \
    -type f \
    \( \
      -name 'compose.yaml' \
      -o -name 'compose.yml' \
      -o -name 'docker-compose.yaml' \
      -o -name 'docker-compose.yml' \
    \) \
    -print0
)

if [[ "$found_compose_file" == false ]]; then
  echo "No Compose files were found under stacks/."
  exit 1
fi

echo "All Compose files are valid."
