#!/usr/bin/env bash

# Stages every package tagged on HEAD (by `nx release --skip-publish`) with `npm stage publish`,
# or only the given tags, which must point at HEAD.
# Staged packages must be approved by a maintainer (`npm stage approve <stage-id>`) to be published.

set -euo pipefail

workspaces="$(yarn workspaces list --json)"
tags="${*:-$(git tag --points-at HEAD)}"

if [ -z "${tags}" ]; then
  echo "No release tags on HEAD, nothing to stage."
  exit 0
fi

failed=()

for tag in ${tags}; do
  if [ "$(git rev-parse "${tag}^{commit}")" != "$(git rev-parse HEAD)" ]; then
    echo "Tag ${tag} does not point at HEAD."
    exit 1
  fi

  name="${tag%@*}"
  location="$(jq -r --arg name "${name}" 'select(.name == $name) | .location' <<< "${workspaces}")"

  if [ -z "${location}" ]; then
    echo "No workspace found for tag ${tag}, skipping."
    continue
  fi

  echo "Staging ${tag} from ${location} ..."
  if ! (cd "${location}" && npm stage publish --access public); then
    # npm logs why the OIDC token exchange failed only at verbose level, then fails with ENEEDAUTH
    grep -h "oidc" "$(ls -t "${HOME}"/.npm/_logs/*-debug-0.log | head -n 1)" || true
    failed+=("${tag}")
  fi
done

if [ "${#failed[@]}" -gt 0 ]; then
  echo "Failed to stage: ${failed[*]}"
  exit 1
fi
