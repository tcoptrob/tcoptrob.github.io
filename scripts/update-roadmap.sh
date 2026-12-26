#!/usr/bin/env bash
set -euo pipefail

# Import a reviewed, immutable viewer build. Plain MkDocs builds use the snapshot.
revision=${1:?Usage: update-roadmap.sh FULL_ROADMAP_COMMIT}
if [[ ! $revision =~ ^[a-f0-9]{40}$ ]]; then
  echo "Expected a full Git commit hash" >&2
  exit 1
fi
source_url=https://github.com/RX-00/robot-optimization-roadmap
site_root=$(cd "$(dirname "$0")/.." && pwd)
build_dir=$(mktemp -d)
trap 'rm -rf "$build_dir"' EXIT

git -C "$build_dir" init --quiet
git -C "$build_dir" fetch --depth=1 "$source_url.git" "$revision"
git -C "$build_dir" checkout --quiet --detach "$revision"
cd "$build_dir"
python3 scripts/sync_from_drawio.py --check
cd website
npm ci
npm run build

assets="$site_root/src/assets/roadmap"
mkdir -p "$assets"
cp dist/roadmap.js "$assets/roadmap.js"
cp ../LICENSE "$assets/LICENSE.txt"
{
  echo "Robot Optimization Roadmap"
  echo "$source_url/tree/$revision"
  echo
  for package in react react-dom scheduler; do
    echo "$package"
    cat "node_modules/$package/LICENSE"
    echo
  done
} > "$assets/SOURCE.txt"
