#!/usr/bin/env bash
# Build a binary .deb that installs scpwifi to /usr/bin.
# Usage: ./packaging/build-deb.sh VERSION
set -euo pipefail

version=${1:?version required}
root=$(cd "$(dirname "$0")/.." && pwd)
stage=$(mktemp -d)
trap 'rm -rf "$stage"' EXIT

mkdir -p "$stage/DEBIAN" "$stage/usr/bin" "$root/dist"
chmod 755 "$stage" "$stage/DEBIAN" "$stage/usr" "$stage/usr/bin"
install -m 0755 "$root/src/scpwifi" "$stage/usr/bin/scpwifi"

cat > "$stage/DEBIAN/control" <<EOF
Package: scpwifi
Version: ${version}
Section: net
Priority: optional
Architecture: all
Maintainer: SCP999CSP <156253812+SCP999CSP@users.noreply.github.com>
Depends: bash (>= 4), network-manager, iw, iproute2
Description: Interactive Wi-Fi menu for NetworkManager
 Connect to a network, switch between station and access-point mode,
 and show host network information.
EOF

dpkg-deb --root-owner-group --build "$stage" "$root/dist/scpwifi_${version}_all.deb"
