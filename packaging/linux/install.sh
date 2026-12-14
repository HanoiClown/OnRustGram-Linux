#!/usr/bin/env bash
set -euo pipefail

REPO="HanoiClown/OnRustGram-Linux"
BIN_DIR="${HOME}/.local/bin"
APP_DIR="${HOME}/.local/share/applications"
ICON_DIR="${HOME}/.local/share/icons/hicolor/256x256/apps"

echo "==> Installing OnRustGram Desktop for Linux..."

ARCH="$(uname -m)"
if [[ "$ARCH" != "x86_64" ]]; then
  echo "Prebuilt tarball currently targets x86_64 (detected: $ARCH). Please build from source with 'cargo build --release'." >&2
  exit 1
fi

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

TARBALL_URL="$(curl -fsSL "https://api.github.com/repos/${REPO}/releases/latest" \
  | grep -oE 'https://[^"]+linux-x86_64\.tar\.gz' | head -n 1)"

if [[ -z "$TARBALL_URL" ]]; then
  echo "ERROR: Could not locate latest Linux release tarball at https://github.com/${REPO}/releases" >&2
  exit 1
fi

echo "==> Downloading ${TARBALL_URL}..."
curl -fL "$TARBALL_URL" -o "${TMP_DIR}/onrustgram.tar.gz"
tar -xzf "${TMP_DIR}/onrustgram.tar.gz" -C "$TMP_DIR"

mkdir -p "$BIN_DIR" "$APP_DIR" "$ICON_DIR"
install -m 0755 "${TMP_DIR}/onrustgram/onrustgram" "${BIN_DIR}/onrustgram"
install -m 0644 "${TMP_DIR}/onrustgram/onrustgram.png" "${ICON_DIR}/onrustgram.png"

sed "s|^Exec=.*|Exec=${BIN_DIR}/onrustgram %u|" "${TMP_DIR}/onrustgram/onrustgram.desktop" \
  > "${APP_DIR}/onrustgram.desktop"

if command -v update-desktop-database >/dev/null 2>&1; then
  update-desktop-database -q "$APP_DIR" || true
fi
if command -v gtk-update-icon-cache >/dev/null 2>&1; then
  gtk-update-icon-cache -q -t -f "${HOME}/.local/share/icons/hicolor" || true
fi

echo ""
echo "OnRustGram installed successfully!"
echo "  Binary:   ${BIN_DIR}/onrustgram"
echo "  Launcher: ${APP_DIR}/onrustgram.desktop"
if [[ ":${PATH}:" != *":${BIN_DIR}:"* ]]; then
  echo "  Tip: Add '${BIN_DIR}' to your PATH or launch OnRustGram from your application menu."
fi
