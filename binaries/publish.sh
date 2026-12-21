#!/usr/bin/env bash
# Uploads each package to its `bin-<tool>-<version>` release (created if missing).
# Usage: GH_TOKEN=… ./publish.sh <dir-with-packages>
set -euo pipefail
DIR=${1:?usage: publish.sh <dir>}
shopt -s nullglob

for file in "$DIR"/*.tar.gz "$DIR"/*.zip; do
  name=$(basename "$file")
  [[ $name =~ ^(apache|mariadb|php|mysql)-([0-9.]+)-(macos|linux|windows)-(x64|arm64)\.(tar\.gz|zip)$ ]] || { echo "skipping $name"; continue; }
  tool=${BASH_REMATCH[1]} version=${BASH_REMATCH[2]}
  tag="bin-$tool-$version"
  if ! gh release view "$tag" >/dev/null 2>&1; then
    notes="Portable $tool $version binaries used by Open AMPP."
    if [ "$tool" = mysql ]; then
      notes="Oracle's official MySQL Community Server $version builds, repackaged for Open AMPP (binaries/repack-mysql.sh): trimmed, and on Linux with libaio and libnuma bundled. Source code: https://dev.mysql.com/downloads/mysql/ (GPLv2)."
    fi
    gh release create "$tag" --title "$tool $version (binaries)" --latest=false --notes "$notes"
  fi
  echo "uploading $name → $tag"
  gh release upload "$tag" "$file" --clobber
  # Where a repackaged archive came from, with the checksums to compare with the vendor's page.
  if [ -f "$file.source" ]; then
    current=$(gh release view "$tag" --json body --jq .body)
    line="- $name ← $(cat "$file.source")"
    grep -qF "$name ←" <<<"$current" || gh release edit "$tag" --notes "$current"$'\n'"$line"
  fi
done
