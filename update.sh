#!/bin/bash
# Points the cask at the newest published release. Changes nothing if it's there already, or if that release has no Mac download yet.
set -euo pipefail
cd "$(dirname "$0")"; CASK=Casks/theguard.rb
read -r tag digest < <(gh api repos/michaeljabbour/theguard/releases/latest --jq '.tag_name as $t | (.assets[] | select(.name == "TheGuard-\($t[1:]).dmg").digest) // "none" | "\($t) \(.)"')
version="${tag#v}"; sum="${digest#sha256:}"
[[ "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "The newest release is called $tag, which isn't a version." >&2; exit 1; }
[ "$digest" != none ] || { echo "$tag has no Mac download, so the cask stays as it is."; exit 0; }
[[ "$sum" =~ ^[0-9a-f]{64}$ ]] || { echo "GitHub gave no checksum for $tag." >&2; exit 1; }
perl -pi -e "s/^  version \".*\"/  version \"$version\"/; s/^  sha256 \".*\"/  sha256 \"$sum\"/" "$CASK"
grep -qx "  version \"$version\"" "$CASK" && grep -qx "  sha256 \"$sum\"" "$CASK"
echo "The cask offers $version."
