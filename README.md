> [!IMPORTANT]
> **Unofficial Fork — Automated Linux AppImage Builds**
>
> This is an **unofficial, automated fork** of [`Universal-Debloater-Alliance/universal-android-debloater-next-generation`](https://github.com/Universal-Debloater-Alliance/universal-android-debloater-next-generation). It automatically syncs upstream updates daily and builds portable Linux `x86_64` AppImages via GitHub Actions (with built-in self-updating disabled via `no-self-update`, since AppImage bundles are read-only).
>
> **Not Affiliated:** This fork is **not** affiliated with, endorsed by, or maintained by the Universal Debloater Alliance.

### Download & Run (Linux `x86_64` AppImage)

1. Download `UAD-ng-<version>-x86_64.AppImage` (and optionally its `.sha256` checksum) from the **[Releases page](https://github.com/krishnendu-m/universal-android-debloater-next-generation/releases)**.
2. Verify (optional), make executable, and run:
   ```sh
   sha256sum -c UAD-ng-<version>-x86_64.AppImage.sha256
   chmod +x UAD-ng-<version>-x86_64.AppImage
   ./UAD-ng-<version>-x86_64.AppImage
   ```
- **`adb` is bundled:** The AppImage includes `adb` from Google's Android SDK Platform-Tools inside `AppDir/usr/bin/` (prepended to `PATH` at launch), so installing host `android-tools` is not required.

### Reporting Bugs

- **AppImage / packaging / CI issues:** Open an issue in [this fork](https://github.com/krishnendu-m/universal-android-debloater-next-generation/issues).
- **UAD-ng application or debloat-list issues:** Report them to the [upstream repository](https://github.com/Universal-Debloater-Alliance/universal-android-debloater-next-generation/issues).

### License & Attribution

- **UAD-ng:** All credit for Universal Android Debloater Next Generation goes to the [Universal Debloater Alliance](https://github.com/Universal-Debloater-Alliance/universal-android-debloater-next-generation) and its contributors, licensed under the **GNU General Public License v3.0 (GPL-3.0)** (see [`LICENSE`](LICENSE)).
- **Bundled `adb`:** Included in the AppImage from Google's [Android SDK Platform-Tools](https://developer.android.com/tools/releases/platform-tools), licensed under the **Apache License 2.0**.

<sub>The original upstream README follows verbatim below. This banner is maintained in [`FORK_NOTICE.md`](FORK_NOTICE.md) and automatically preserved by [`.github/workflows/sync-upstream.yml`](.github/workflows/sync-upstream.yml).</sub>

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
