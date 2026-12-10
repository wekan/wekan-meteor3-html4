#!/usr/bin/env bash
set -euo pipefail
repo=wekan/wekan-meteor3-html4
version="${1:-}"
if [ -z "$version" ]; then
    version="$(gh release view --repo "$repo" --json tagName --jq .tagName)"
fi
exec gh workflow run release-all-missing.yml --repo "$repo" --ref main -f version="${version#v}"
