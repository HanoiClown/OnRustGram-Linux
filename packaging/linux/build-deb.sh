#!/usr/bin/env bash
set -euo pipefail

VERSION="${1:-1.2.0}"
ARCH="${2:-amd64}"
BIN_PATH="target/release/OnRustGram"
OUT_DIR="dist"
PKG_ROOT="$(mktemp -d)"
trap 'rm -rf "$PKG_ROOT"' EXIT

if [[ ! -f "$BIN_PATH" ]]; then
  echo "ERROR: $BIN_PATH not found. Run 'cargo build --release' first." >&2
  exit 1
fi

mkdir -p "$OUT_DIR"
mkdir -p "$PKG_ROOT/DEBIAN"
mkdir -p "$PKG_ROOT/usr/bin"
mkdir -p "$PKG_ROOT/usr/share/applications"
mkdir -p "$PKG_ROOT/usr/share/icons/hicolor/256x256/apps"
mkdir -p "$PKG_ROOT/usr/share/doc/onrustgram"

install -m 0755 "$BIN_PATH" "$PKG_ROOT/usr/bin/onrustgram"
ln -sf /usr/bin/onrustgram "$PKG_ROOT/usr/bin/OnRustGram"
install -m 0644 packaging/linux/onrustgram.desktop "$PKG_ROOT/usr/share/applications/onrustgram.desktop"
install -m 0644 assets/onrustgram.png "$PKG_ROOT/usr/share/icons/hicolor/256x256/apps/onrustgram.png"
install -m 0644 LICENSE "$PKG_ROOT/usr/share/doc/onrustgram/copyright"

INSTALLED_KB=$(du -sk "$PKG_ROOT/usr" | awk '{print $1}')

cat > "$PKG_ROOT/DEBIAN/control" <<EOF
Package: onrustgram
Version: ${VERSION}
Section: net
Priority: optional
Architecture: ${ARCH}
Installed-Size: ${INSTALLED_KB}
Maintainer: HanoiClown <199970012+HanoiClown@users.noreply.github.com>
Homepage: https://github.com/HanoiClown/OnRustGram-Linux
Depends: libc6, libgl1, libgtk-3-0t64 | libgtk-3-0, libayatana-appindicator3-1 | libappindicator3-1, libxdo3
Description: Pure-Rust desktop Telegram client (AyuGram-inspired, GPLv3)
 Clean-room Rust desktop Telegram client with Night Mode UI, Ghost Mode,
 Anti-Delete Media Vault, Visual Word-Diff Edit History, Multi-Account
 Switching, SOCKS5 Proxy, Streamer Mode, and Local Passcode Encryption.
EOF

cat > "$PKG_ROOT/DEBIAN/postinst" <<'EOF'
#!/bin/sh
set -e
if command -v update-desktop-database >/dev/null 2>&1; then
  update-desktop-database -q /usr/share/applications || true
fi
if command -v gtk-update-icon-cache >/dev/null 2>&1; then
  gtk-update-icon-cache -q -t -f /usr/share/icons/hicolor || true
fi
EOF
chmod 0755 "$PKG_ROOT/DEBIAN/postinst"

DEB_FILE="${OUT_DIR}/OnRustGram-${VERSION}-linux-${ARCH}.deb"
dpkg-deb --build --root-owner-group "$PKG_ROOT" "$DEB_FILE"
echo "Built Debian package: $DEB_FILE"
