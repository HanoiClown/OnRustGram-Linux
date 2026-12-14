# OnRustGram for Linux (`v1.2.0`)

Dedicated **Linux** edition of **OnRustGram** — a clean-room, pure-Rust desktop Telegram client with an authentic Telegram / AyuGram Desktop Night Mode UI (`#17212B` / `#0E1621`), direct MTProto (`grammers-client`), ACID local archiving (`redb 5`), Ghost Mode, Anti-Delete Media Vault, Visual Word-Diff Edit History, Multi-Account Switching, SOCKS5 Proxy, Streamer Mode, Local Passcode Encryption (`ChaCha20-Poly1305`), native **Wayland & X11** support, GTK/AppIndicator System Tray, FreeDesktop notifications, and `~/.config/autostart` support.

Licensed under the **GNU General Public License v3.0** — see [LICENSE](LICENSE).

## Download & Install

### Option 1: Debian / Ubuntu / Linux Mint / Pop!_OS (`.deb`)
Download the latest `.deb` from **[GitHub Releases](https://github.com/HanoiClown/OnRustGram-Linux/releases/latest)** and install:
```bash
sudo apt install ./OnRustGram-1.2.0-linux-amd64.deb
onrustgram
```

### Option 2: Universal One-Line Installer (Arch, Fedora, openSUSE, any x86_64 distro)
Installs cleanly into `~/.local/bin/onrustgram` + application menu launcher (no `sudo` required):
```bash
curl -fsSL https://raw.githubusercontent.com/HanoiClown/OnRustGram-Linux/main/packaging/linux/install.sh | bash
```
To uninstall later:
```bash
curl -fsSL https://raw.githubusercontent.com/HanoiClown/OnRustGram-Linux/main/packaging/linux/uninstall.sh | bash
```

### Option 3: Portable `.tar.gz`
Download `OnRustGram-1.2.0-linux-x86_64.tar.gz` from **[Releases](https://github.com/HanoiClown/OnRustGram-Linux/releases/latest)**, extract, and run `./onrustgram`.

### Runtime System Libraries (Non-Debian Distros)
- **Arch / Manjaro**: `sudo pacman -S gtk3 libayatana-appindicator xdotool`
- **Fedora**: `sudo dnf install gtk3 libayatana-appindicator-gtk3 xdotool`

---

## Other Operating Systems
- **Windows (`OnRustGram-Setup.exe` + Portable)**: **[HanoiClown/OnRustGram](https://github.com/HanoiClown/OnRustGram)**
- **macOS (Apple Silicon & Intel `.dmg`)**: **[HanoiClown/OnRustGram-macOS](https://github.com/HanoiClown/OnRustGram-macOS)**

---

## Build from Source

```bash
# Ubuntu / Debian build dependencies
sudo apt install -y pkg-config libssl-dev libgtk-3-dev libayatana-appindicator3-dev \
  libxdo-dev libxkbcommon-dev libwayland-dev libxcb-shape0-dev libxcb-xfixes0-dev \
  libgl1-mesa-dev libfontconfig1-dev

cargo test
cargo build --release
./target/release/OnRustGram

# Build a .deb package locally
./packaging/linux/build-deb.sh 1.2.0 amd64
```

## License

This project is licensed under the **GNU General Public License v3.0 (GPL-3.0-or-later)**. See [LICENSE](LICENSE) for full details.
