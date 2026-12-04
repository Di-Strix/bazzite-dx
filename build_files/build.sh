#!/usr/bin/env bash

set -eo pipefail

here="$(dirname "$0")"
CONTEXT_PATH="$(realpath "$here/..")"
STAGES_PATH="$(realpath "$here")"

if [ -n "$(find "${CONTEXT_PATH}/files" -type f ! -name '.gitkeep' -print -quit)" ]; then
  printf '::group:: ===file-copying===\n'
  cp -avf "${CONTEXT_PATH}/files/." /
  printf '::endgroup::\n'
fi

while IFS= read -r -d '' script; do
  printf '::group:: ===%s===\n' "$(basename "$script")"
  "$script"
  printf '::endgroup::\n'
done < <(find "${STAGES_PATH}" -maxdepth 1 -iname '*-*.sh' -type f -print0 |
  sort -z -V)
