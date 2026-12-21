#!/usr/bin/env bash
# Repackages Oracle's official MySQL build for one platform: nothing is compiled.
# Usage: WORK=/tmp/build ./repack-mysql.sh <version> <target> <output-dir>
#   target: linux-x64, linux-arm64, macos-x64, macos-arm64 or windows-x64
# Produces: <output>/mysql-<version>-<os>-<arch>.tar.gz (.zip for Windows, unchanged)
#
# Linux targets must run on that architecture, on the oldest supported glibc (AlmaLinux 8, like
# the other builds): Oracle's mysqld needs libaio and libnuma from the system, which many distros
# lack or rename (Ubuntu 24.04 ships libaio.so.1t64), so they are copied into the package.
# macOS and Windows targets run anywhere: their archives are only trimmed or renamed.
set -euo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
VERSION=${1:?usage: repack-mysql.sh <version> <target> <output>}
TARGET=${2:?usage: repack-mysql.sh <version> <target> <output>}
OUT=$(mkdir -p "${3:?usage: repack-mysql.sh <version> <target> <output>}" && cd "$3" && pwd)
WORK=${WORK:-$PWD/build-work}
mkdir -p "$WORK" && WORK=$(cd "$WORK" && pwd)
source "$HERE/sources.sh"
source "$HERE/lib.sh"

case "$TARGET" in
  linux-x64 | linux-arm64 | macos-x64 | macos-arm64) asset="mysql-$VERSION-$TARGET.tar.gz" ;;
  windows-x64) asset="mysql-$VERSION-$TARGET.zip" ;;
  *) die "unknown target: $TARGET" ;;
esac
if [[ $TARGET == linux-* ]] && [ "linux-$ARCH" != "$TARGET" ]; then
  die "$TARGET must be repackaged on Linux $TARGET (this is $OS-$ARCH)"
fi

# CI sets SKIP_EXISTING=1 so adding a version does not republish the published ones.
if [ "${SKIP_EXISTING:-}" = 1 ] && curl -fsSL ${GH_TOKEN:+-H "Authorization: Bearer $GH_TOKEN"} \
  "https://api.github.com/repos/${GITHUB_REPOSITORY:-Jmzp/open-ampp}/releases/tags/bin-mysql-$VERSION" 2>/dev/null \
  | grep -q "\"name\": *\"$asset\""; then
  log "$asset is already published; skipping"
  exit 0
fi

# Find the archive: the newest patch is in Downloads/, older ones in archives/.
url=""
for name in $(mysql_candidates "$VERSION" "$TARGET"); do
  for base in $(mysql_base_urls "$VERSION"); do
    if curl -fsIL -o /dev/null "$base/$name"; then url="$base/$name"; break 2; fi
  done
done
[ -n "$url" ] || die "no MySQL $VERSION archive found for $TARGET (tried: $(mysql_candidates "$VERSION" "$TARGET"))"
name=$(basename "$url")
mkdir -p "$WORK/downloads"
file="$WORK/downloads/$name"
if [ ! -f "$file" ]; then
  log "downloading $url"
  curl -fsSL --retry 3 -o "$file.part" "$url"
  mv "$file.part" "$file"
fi
actual=$(sha256 "$file")
if expected=$(mysql_sha256 "$name"); then
  [ "$actual" = "$expected" ] || die "checksum mismatch for $name: $actual != $expected"
else
  log "no pinned SHA-256 for $name; taken from Oracle's CDN over HTTPS"
fi
md5=$( (md5sum "$file" 2>/dev/null || md5 -r "$file") | cut -d' ' -f1)
# Provenance for the release notes (see publish.sh).
printf '%s  sha256 %s  md5 %s  (%s)\n' "$name" "$actual" "$md5" "$url" >"$OUT/$asset.source"

if [ "$TARGET" = windows-x64 ]; then
  # Windows: the official zip as is (the installer flattens its single root folder).
  cp "$file" "$OUT/$asset"
  log "package: $OUT/$asset (sha256 $(sha256 "$OUT/$asset"))"
  exit 0
fi

PREFIX="$WORK/mysql-$VERSION-$TARGET"
rm -rf "$PREFIX" "$WORK/extract-mysql" && mkdir -p "$WORK/extract-mysql"
case "$name" in
  *.tar.xz) tar -xJf "$file" -C "$WORK/extract-mysql" ;;
  *.tar.gz) tar -xzf "$file" -C "$WORK/extract-mysql" ;;
esac
mv "$WORK/extract-mysql"/mysql-* "$PREFIX"

log "trimming"
# Headers, docs, test suite, debug builds and the router: not needed to run a local server.
rm -rf "$PREFIX"/{include,man,docs,mysql-test,mysqlrouter-log-rotate} "$PREFIX/lib/plugin/debug"
rm -f "$PREFIX"/bin/mysqld-debug "$PREFIX"/bin/mysqlrouter* "$PREFIX"/lib/*.a
find "$PREFIX/lib" -name '*.a' -delete

if [[ $TARGET == linux-* ]]; then
  log "bundling libaio and libnuma"
  private="$PREFIX/lib/private"
  mkdir -p "$private"
  mysqld="$PREFIX/bin/mysqld"
  for lib in $(readelf -d "$mysqld" | awk '/NEEDED/ {gsub(/[][]/, "", $5); print $5}' | grep -E '^lib(aio|numa)\.so'); do
    path=$(ldconfig -p | awk -v l="$lib" '$1 == l && /x86-64|AArch64/ {print $NF; exit}')
    [ -n "$path" ] || die "$lib is missing on the build machine (dnf install libaio numactl-libs)"
    cp -L "$path" "$private/$lib"
  done
  # mysqld finds its private libraries through RUNPATH; make sure lib/private is on it.
  rpath=$(patchelf --print-rpath "$mysqld")
  case ":$rpath:" in
    *':$ORIGIN/../lib/private:'*) ;;
    *) patchelf --set-rpath "${rpath:+$rpath:}\$ORIGIN/../lib/private" "$mysqld" ;;
  esac
  for lib in libaio libnuma; do
    where=$(ldd "$mysqld" | awk -v l="$lib" '$1 ~ "^" l {print $3}')
    [ -z "$where" ] || [[ $(readlink -f "$where") == "$(readlink -f "$private")"/* ]] || die "mysqld still loads $lib from $where"
  done
  verify_relocatable "$PREFIX"
  "$mysqld" --version
fi

package "$PREFIX" "mysql-$VERSION" "$OUT/$asset"
