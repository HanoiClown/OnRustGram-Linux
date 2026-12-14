#!/usr/bin/env bash
set -euo pipefail

rm -f "${HOME}/.local/bin/onrustgram"
rm -f "${HOME}/.local/share/applications/onrustgram.desktop"
rm -f "${HOME}/.local/share/icons/hicolor/256x256/apps/onrustgram.png"
rm -f "${XDG_CONFIG_HOME:-${HOME}/.config}/autostart/onrustgram.desktop"

if command -v update-desktop-database >/dev/null 2>&1; then
  update-desktop-database -q "${HOME}/.local/share/applications" || true
fi

echo "OnRustGram uninstalled. Local chat archive/session data in ~/.local/share/onrustgram was preserved."
