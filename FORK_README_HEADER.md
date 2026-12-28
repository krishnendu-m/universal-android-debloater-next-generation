<div align="center">

# ☕ UAD-ng — Automated Linux AppImage Fork

[![Build Linux AppImage](https://github.com/krishnendu-m/universal-android-debloater-next-generation/actions/workflows/build-appimage.yml/badge.svg)](https://github.com/krishnendu-m/universal-android-debloater-next-generation/actions/workflows/build-appimage.yml)
[![Sync Upstream](https://github.com/krishnendu-m/universal-android-debloater-next-generation/actions/workflows/sync-upstream.yml/badge.svg)](https://github.com/krishnendu-m/universal-android-debloater-next-generation/actions/workflows/sync-upstream.yml)
[![Latest Release](https://img.shields.io/github/v/release/krishnendu-m/universal-android-debloater-next-generation?label=latest%20AppImage&color=7C3AED)](https://github.com/krishnendu-m/universal-android-debloater-next-generation/releases/latest)
[![License: GPL-3.0](https://img.shields.io/badge/License-GPL--3.0-blue.svg)](LICENSE)

**Unofficial, auto-synced fork** of [`Universal-Debloater-Alliance/universal-android-debloater-next-generation`](https://github.com/Universal-Debloater-Alliance/universal-android-debloater-next-generation) that pulls upstream updates daily and publishes **two portable Linux `x86_64` AppImages** on every sync and release.

</div>

> [!IMPORTANT]
> **Unofficial Fork Disclaimer:** This repository is **not** affiliated with, endorsed by, or maintained by the **Universal Debloater Alliance**. Both AppImages are built with `no-self-update` (since AppImage SquashFS bundles are read-only) and bundle `adb` from Google's Android SDK Platform-Tools.

## ✨ Two Editions — Choose Your Flavor

| Edition | AppImage Filename | What's Inside |
| :--- | :--- | :--- |
| **📦 Vanilla** | `UAD-ng-<version>-x86_64.AppImage` | 100% untouched upstream UAD-ng UI & functionality, packaged as a portable AppImage with bundled `adb`. |
| **☕ Caffeinated** | `UAD-ng-Caffeinated-<version>-x86_64.AppImage` | **Purely cosmetic Liquid Glass UI/UX edition** — ambient aurora/porcelain gradients, translucent frosted-glass cards, crisp 1px specular borders, soft depth shadows, pill buttons, refined spacing, and a distinct launcher name/icon so you can run both side-by-side. **Zero functional changes.** |

- **Zero merge-conflict design:** All Caffeinated styling lives in [`caffeinated/`](caffeinated/) as an isolated patch (`liquid-glass.patch`) applied only during the Caffeinated build job. If a future upstream UI refactor ever breaks the patch, the **Vanilla** AppImage still builds and publishes automatically.
- **Identical core behavior:** ADB commands, package lists, safety checks, backups/restores, and settings work identically across both editions.

## 🖼️ UI Comparison

| Vanilla (Upstream UI) | ☕ Caffeinated (Liquid Glass UI) |
| :---: | :---: |
| ![Vanilla UAD-ng UI](docs/screenshots/vanilla.png) | ![Caffeinated Liquid Glass UI](docs/screenshots/caffeinated.png) |

## 🚀 Download & Quick Start

1. Download your preferred `.AppImage` (and optional `.sha256` checksum) from the **[Releases page](https://github.com/krishnendu-m/universal-android-debloater-next-generation/releases)**.
2. Verify (optional), make executable, and launch:

```sh
# Optional checksum verification
sha256sum -c UAD-ng-Caffeinated-<version>-x86_64.AppImage.sha256

# Make executable and run
chmod +x UAD-ng-*.AppImage
./UAD-ng-<version>-x86_64.AppImage              # Vanilla
./UAD-ng-Caffeinated-<version>-x86_64.AppImage  # Caffeinated (Liquid Glass UI)
```

- **🧰 `adb` is bundled:** Google's Android SDK Platform-Tools `adb` is included inside `AppDir/usr/bin/` and prepended to `PATH` at startup — no host `android-tools` installation is required.
- **🖥️ Wayland & X11:** Built on `ubuntu-22.04` for broad glibc compatibility across Linux distributions.

## 🐛 Where to Report Bugs

- **AppImage packaging, auto-sync, or ☕ Caffeinated UI issues:** Report them in [this fork's issues](https://github.com/krishnendu-m/universal-android-debloater-next-generation/issues).
- **Core UAD-ng bugs, ADB behavior, or debloat-list issues:** Report them to the [upstream repository](https://github.com/Universal-Debloater-Alliance/universal-android-debloater-next-generation/issues).

## ⚖️ License & Attribution

- **UAD-ng:** All credit belongs to the [Universal Debloater Alliance](https://github.com/Universal-Debloater-Alliance/universal-android-debloater-next-generation) and its contributors, licensed under the **GNU General Public License v3.0 (GPL-3.0)** ([`LICENSE`](LICENSE)).
- **Bundled `adb`:** Distributed from Google's [Android SDK Platform-Tools](https://developer.android.com/tools/releases/platform-tools), licensed under the **Apache License 2.0**.

<sub>The original upstream README follows verbatim below. This header is maintained in [`FORK_README_HEADER.md`](FORK_README_HEADER.md) and automatically preserved by [`.github/workflows/sync-upstream.yml`](.github/workflows/sync-upstream.yml).</sub>
