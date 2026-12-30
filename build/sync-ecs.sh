#!/usr/bin/env sh
# Copies the blink Rust binaries bundled in the ECS package into bin/
# Usage: build/sync-ecs.sh [tag or branch], defaults to the latest release
set -e

VERSION="${1:-$(gh release view -R ecsphp/ecs --json tagName --jq .tagName)}"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

git -c advice.detachedHead=false clone --quiet --depth 1 --branch "$VERSION" https://github.com/ecsphp/ecs "$TMP/ecs"

# older releases bundle the Go binaries
case "$(cat "$TMP/ecs/bin/blink.version")" in
    ecs-rust-*) ;;
    *)
        echo "ECS $VERSION has no Rust binaries, use 13.4.0 or later" >&2
        exit 1
        ;;
esac

for platform in linux-amd64 linux-arm64 darwin-amd64 darwin-arm64; do
    cp "$TMP/ecs/bin/blink-$platform" "$ROOT/bin/blink-$platform"
    chmod +x "$ROOT/bin/blink-$platform"
done

echo "Synced blink binaries from ECS $VERSION, $(git -C "$TMP/ecs" rev-parse --short HEAD)"
