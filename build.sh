#!/bin/bash
# Build OpenScreamer Vulkan for Switch 2 (needs git and Docker)
set -e
cd "$(dirname "$0")"
SRC=work/openscreamer
STAMP="$(cksum < switch2.patch)"
# a newer patch: start again from a clean copy
if [ "$(cat "$SRC/.patched" 2>/dev/null)" != "$STAMP" ]; then
  rm -rf "$SRC"; mkdir -p work
  git clone -q https://github.com/ItsDanik/openscreamer "$SRC"
  git -C "$SRC" checkout -q 96109a8d1b1d80f8423ac3ca114caeb4a1b23366
  git -C "$SRC" apply "$PWD/switch2.patch"
  mkdir -p "$SRC/switch2"
  cp icon.jpg "$SRC/switch2/icon.jpg"
  echo "$STAMP" > "$SRC/.patched"
fi
docker build -t openscreamer-vk-switch2 .
mkdir -p out
docker run --rm -v "$PWD:/kit" -w "/kit/$SRC" openscreamer-vk-switch2 bash /kit/compile.sh
