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
