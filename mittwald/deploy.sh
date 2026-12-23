#!/usr/bin/env bash
# Takes the program out of IMAGE and runs it (action.yml).
set -euo pipefail
dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
# skopeo reads a tag or a digest, not both: the digest decides.
skopeo copy --quiet --override-os linux --override-arch amd64 "docker://${IMAGE%%:v*}@${IMAGE##*@}" "dir:$dir/image"
# The layers in their order: the last one that has the program wins.
while read -r layer; do
  tar -xzf "$dir/image/${layer#sha256:}" -C "$dir" mittwald-container-action 2> /dev/null || true
done < <(jq -r '.layers[].digest' "$dir/image/manifest.json")
[ -x "$dir/mittwald-container-action" ] || { echo "::error::$IMAGE holds no mittwald-container-action"; exit 1; }
"$dir/mittwald-container-action"
