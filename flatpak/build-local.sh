#!/bin/sh
set -eu

root="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
stage="$root/flatpak/build-src"
rm -rf "$stage"
mkdir -p "$stage"
tar -C "$root" \
    --exclude=.git \
    --exclude=build \
    --exclude='build-*' \
    --exclude=disc \
    --exclude=workspace \
    --exclude=saves \
    --exclude=.flatpak-builder \
    --exclude=flatpak/build-src \
    --exclude=flatpak/build \
    --exclude=flatpak/.flatpak-builder \
    --exclude=flatpak/repo \
    --exclude=flatpak/Tekken_3_for_Linux-x86_64.flatpak \
    -cf - . | tar -C "$stage" -xf -

# The camera hook generator needs the local executable extracted from the
# user's legally owned disc image. It is build input only and is never installed.
mkdir -p "$stage/disc"
if [ -f "$root/disc/SLUS_004.02" ]; then
    cp "$root/disc/SLUS_004.02" "$stage/disc/SLUS_004.02"
else
    echo "Missing $root/disc/SLUS_004.02; extract it from your own Tekken 3 USA disc first." >&2
    exit 1
fi

cd "$root/flatpak"
flatpak-builder --user --install --install-deps-from=flathub --force-clean \
    --disable-rofiles-fuse \
    --repo=repo build tekken3.for.linux.yml
flatpak build-bundle repo Tekken_3_for_Linux-x86_64.flatpak \
    tekken3.for.linux master

echo "Built Tekken_3_for_Linux-x86_64.flatpak and installed. Launch with: flatpak run tekken3.for.linux"
