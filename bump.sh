#!/bin/bash
# bump.sh <cask> <version> <disk image>: names a new release in the tap. Each app's Tools/publish.sh calls it.
set -euo pipefail
cd "$(dirname "$0")"
cask="Casks/$1.rb" version="$2" sum="$(shasum -a 256 "$3" | cut -d' ' -f1)"
git pull -q --ff-only
sed -i '' -E "s/^  version \".*\"/  version \"$version\"/; s/^  sha256 \".*\"/  sha256 \"$sum\"/" "$cask"
git diff --quiet -- "$cask" && exit 0
git commit -q -m "$1 $version" -- "$cask"
git push -q origin main:main
