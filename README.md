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

---

# Universal Android Debloater Next Generation

> [!warning]
> **DISCLAIMER**: Use at your own risk. We're not responsible for anything that could happen to your devices.

<div align=center>
<img width=75% alt="screenshot of apps view" src=./resources/screenshots/v1.0.2.png>
</div>

This is a detached fork of the [UAD project](https://github.com/0x192/universal-android-debloater). This aims to improve privacy and efficiency (energy, speed, memory) by removing unnecessary and obscure system apps.
This can also improve security by reducing the [attack surface](https://en.wikipedia.org/wiki/Attack_surface). Read [the wiki](https://github.com/Universal-Debloater-Alliance/universal-android-debloater-next-generation/wiki) for more details.

## Documentation

Everything about UAD-ng (and related stuff) can be found on the Wiki, such as:

- [Getting started](https://github.com/Universal-Debloater-Alliance/universal-android-debloater-next-generation/wiki/Getting-started)
- Features of this app
- [Usage guide](https://github.com/Universal-Debloater-Alliance/universal-android-debloater-next-generation/wiki/Usage)
- Suggested Android app replacements
- How to get the cutting-edge version by [building the source-code](https://github.com/Universal-Debloater-Alliance/universal-android-debloater-next-generation/wiki/Building-from-source)
- Weird things OEMs do
- [Suggested apps for analyzing APKs](https://github.com/Universal-Debloater-Alliance/universal-android-debloater-next-generation/wiki/How-to-contribute#useful-apps)

## Privacy

UAD-ng does not collect or transmit any user data. The only external connections are `GET` requests to GitHub for fetching the [package list](https://github.com/Universal-Debloater-Alliance/universal-android-debloater-next-generation/blob/main/resources/assets/uad_lists.json) ([crates/uad-core/src/uad_lists.rs](crates/uad-core/src/uad_lists.rs)) and checking for updates ([crates/uad-core/src/update.rs](crates/uad-core/src/update.rs)).

## Contact

**For real-time communication and support, consider joining our Discord guild:**

[<img width=64em alt="Discord symbol" src=./resources/images/icon_clyde_blurple.svg>](https://discord.gg/CzwbMCPEZa)

**If you prefer using Matrix, we have a bridge to Discord:**

[<img width=64em src=https://matrix.org/images/matrix-favicon.svg>](https://matrix.to/#/#uad-ng:matrix.org)

## Friends

Several projects integrate with or depend on UAD-ng's data and tools:

- **[Canta](https://github.com/samolego/Canta)** — A mobile Android debloater that uses Shizuku for rootless privilege escalation. It integrates with UAD-ng's Universal Debloat List to provide safe package recommendations without requiring a PC.

- **Projects by [Muntashir Akon](https://github.com/MuntashirAkon):**
  - **[AppManager](https://github.com/MuntashirAkon/AppManager)** — An advanced Android app manager with powerful debloating features.
  - **[android-debloat-list](https://github.com/MuntashirAkon/android-debloat-list)** — A comprehensive, community-driven list of Android packages to debloat, based on UAD-ng's list.
- **[De-Bloater](https://github.com/sunilpaulmathew/De-Bloater)** — An application using the power of Magisk to debloat unwanted system apps!

## Special thanks

- [@0x192](https://github.com/0x192) who created the original UAD project.
- [@mawilms](https://github.com/mawilms) for his LotRO plugin manager ([Lembas](https://github.com/mawilms/lembas)) which helped a lot to understand how to use the [Iced](https://github.com/iced-rs/iced) GUI library.
- [@casperstorm](https://github.com/casperstorm) for the UI/UX inspiration.
