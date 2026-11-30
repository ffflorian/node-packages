#!/usr/bin/env bash

# Stages every package tagged on HEAD (by `nx release --skip-publish`) with `npm stage publish`.
# Staged packages must be approved by a maintainer (`npm stage approve <stage-id>`) to be published.

set -euo pipefail

workspaces="$(yarn workspaces list --json)"
tags="$(git tag --points-at HEAD)"

if [ -z "${tags}" ]; then
  echo "No release tags on HEAD, nothing to stage."
  exit 0
fi

for tag in ${tags}; do
  name="${tag%@*}"
  location="$(jq -r --arg name "${name}" 'select(.name == $name) | .location' <<< "${workspaces}")"

  if [ -z "${location}" ]; then
    echo "No workspace found for tag ${tag}, skipping."
    continue
  fi

  echo "Staging ${tag} from ${location} ..."
  (cd "${location}" && npm stage publish --access public)
done
