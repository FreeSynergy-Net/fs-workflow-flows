#!/usr/bin/env bash
# Stages the flow files for `fs-blueprint package set workflows workflows`: usage  stage.sh [FS_TOOL_RELEASE_CHECKOUT]
# Copies top-level workflows/*.yaml and data/workflow-aliases.tsv of fs-tool-release (at the full sha in packaging/fs-tool-release.pin) flat into ./workflows.
# Content is defined there, never committed here; the staged folder must match the digest in packaging/flows.sha256 (sha256 of the sorted per-file sha256 lines), else it fails.
# Bump: run with FS_STAGE_UPDATE_DIGEST=1 after changing the pin; review the new digest in the diff.
set -euo pipefail
here=$(cd "$(dirname "$0")/.." && pwd); pin=$(cat "$here/packaging/fs-tool-release.pin")
[[ "$pin" =~ ^[0-9a-f]{40}$ ]] || { echo "pin is not a full sha: $pin" >&2; exit 1; }
src=${1:-}
if [[ -z "$src" ]]; then
  src=$(mktemp -d -p "${RUNNER_TEMP:-$here}"); trap 'rm -rf "$src"' EXIT; git -C "$src" init -q
  git -C "$src" fetch -q --depth 1 https://github.com/FreeSynergy-Net/fs-tool-release "$pin"; git -C "$src" checkout -q FETCH_HEAD
fi
[[ "$(git -C "$src" rev-parse HEAD)" == "$pin" ]] || { echo "checkout is not at the pin $pin" >&2; exit 1; }
rm -rf "$here/workflows"
for f in "$src"/workflows/*.yaml; do install -D -m644 "$f" "$here/workflows/$(basename "$f")"; done
install -D -m644 "$src/data/workflow-aliases.tsv" "$here/workflows/workflow-aliases.tsv"
digest=$(cd "$here/workflows" && LC_ALL=C find . -type f -printf '%P\n' | LC_ALL=C sort | xargs sha256sum | sha256sum | cut -d' ' -f1)
if [[ -n "${FS_STAGE_UPDATE_DIGEST:-}" ]]; then echo "$digest" > "$here/packaging/flows.sha256"; fi
[[ "$digest" == "$(cat "$here/packaging/flows.sha256")" ]] || { echo "digest mismatch: staged $digest, committed $(cat "$here/packaging/flows.sha256")" >&2; exit 1; }
echo "staged $(ls "$here/workflows" | wc -l) files at $pin, digest $digest"
