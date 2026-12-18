#!/usr/bin/env sh
# Copies the blink Go binaries of an ECS release into bin/
# Usage: build/sync-ecs.sh [version], defaults to the latest release
set -e

VERSION="${1:-$(gh release view -R ecsphp/ecs --json tagName --jq .tagName)}"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

BLINK_TAG="$(curl -sSfL "https://raw.githubusercontent.com/ecsphp/ecs/$VERSION/bin/blink.version")"
RELEASE_URL="https://github.com/ecsphp/ecs-src/releases/download/$BLINK_TAG"

cd "$TMP"
curl -sSfL -O "$RELEASE_URL/checksums.txt"

for platform in linux-amd64 linux-arm64 darwin-amd64 darwin-arm64; do
    curl -sSfL -O "$RELEASE_URL/blink-$platform"
    grep "  blink-$platform\$" checksums.txt >> expected.txt
done

# verify all before replacing any
sha256sum -c expected.txt

for platform in linux-amd64 linux-arm64 darwin-amd64 darwin-arm64; do
    cp "blink-$platform" "$ROOT/bin/blink-$platform"
    chmod +x "$ROOT/bin/blink-$platform"
done

echo "Synced blink binaries from ECS $VERSION"
