#!/usr/bin/env bash
# Stages the flow files for `fs-blueprint package set workflows workflows`: usage  stage.sh [FS_TOOL_RELEASE_CHECKOUT]
# Copies top-level workflows/*.yaml and data/workflow-aliases.tsv of fs-tool-release (at the pin) flat into ./workflows. Content is defined there, never edited here.
set -euo pipefail
here=$(cd "$(dirname "$0")/.." && pwd); pin=$(cat "$here/packaging/fs-tool-release.pin")
src=${1:-}
if [[ -z "$src" ]]; then
  src=$(mktemp -d); git -C "$src" init -q
  git -C "$src" fetch -q --depth 1 https://github.com/FreeSynergy-Net/fs-tool-release "$pin"; git -C "$src" checkout -q FETCH_HEAD
fi
[[ "$(git -C "$src" rev-parse HEAD)" == "$pin" ]] || { echo "checkout is not at the pin $pin" >&2; exit 1; }
rm -rf "$here/workflows"
for f in "$src"/workflows/*.yaml; do install -D -m644 "$f" "$here/workflows/$(basename "$f")"; done
install -D -m644 "$src/data/workflow-aliases.tsv" "$here/workflows/workflow-aliases.tsv"
echo "staged $(ls "$here/workflows" | wc -l) files at $pin"
