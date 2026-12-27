<div align="center">

<img src="assets/images/icon.png" alt="嘉豪Clash" width="88">

# 嘉豪Clash

Unofficial Android fork of [FlClash](https://github.com/concord-net/FlClash), with an Apple Liquid Glass theme, a HyperOS skin, Android 16 Live Updates and a rewritten disclaimer.

**English** · [简体中文](README_zh_CN.md)

[License](LICENSE) · [Download](#download) · [Changes](#what-is-different-from-upstream) · [Build from source](#build-from-source)

</div>

> **Unofficial modified build.** This repository is a fork of `concord-net/FlClash` and is not affiliated with, endorsed by, or supported by the FlClash, Concord or prism_ui authors. The app itself does not provide any proxy server, node or subscription service. GPL-3.0 applies; see [License and credits](#license-and-credits).

## What is different from upstream

This fork is maintained for Android phones and is based on FlClash upstream `main`.

- **Apple Liquid Glass is the default skin.** The default primary colour is iOS blue; an optional HyperOS skin uses a separate blue palette and switches glass off. Both are defined in `lib/common/theme_tokens.dart` and reuse the built-in `prism_ui` components rather than adding a third-party UI library.
- **Continuous corners.** Rounded shapes continue to use the built-in `RoundedSuperellipseBorder` and superellipse `AppShape`/`AppCorner` tokens; the skin tokens carry corner scale and smoothing (`0.6`) for later tuning.
- **Android 16 Live Updates.** With Android 16's standard `NotificationCompat` promoted-notification API, the ongoing VPN notification can be promoted to a Super Island / Fluid Cloud card — no Xiaomi or OPPO private APIs and no Shizuku. The small island shows the exit country/region; the expanded island adds the exit IP, live speed and a connection timer. A **Live updates** setting can turn promotion off and falls back to the normal notification.
- **Simpler consent.** The launch disclaimer uses a checkbox acknowledgement instead of typing the statement again.
- **JiahaoClash identity.** The launcher, notification and title labels read 嘉豪Clash / 嘉豪Clash Debug. The debug `PRE` corner banner is removed. The About page no longer lists Other contributors or the Telegram entry.
- **Own disclaimer and version.** The in-app disclaimer describes this as an unofficial modified build of FlClash and explains its GPL-3.0 relationship. The version is `1.0.0-pre.1`.

The proxy core, routing, profiles, subscriptions and VPN service logic are unchanged from the upstream FlClash source this fork is based on. Changes live in `lib/`, `android/`, `arb/` and tests; see `git diff` against upstream `main`.

## Download

**Latest test build: `v1.0.0-pre.1`**

- APK in this repository: [`artifacts/android/JiaHaoClash-1.0.0-pre.1-arm64-release.apk`](artifacts/android/JiaHaoClash-1.0.0-pre.1-arm64-release.apk)
- SHA-256: [`artifacts/android/JiaHaoClash-1.0.0-pre.1-SHA256SUMS.txt`](artifacts/android/JiaHaoClash-1.0.0-pre.1-SHA256SUMS.txt)
- GitHub release: <https://github.com/xiejiahao111227/JiaHaoClash/releases/tag/v1.0.0-pre.1>

| Item | Value |
| --- | --- |
| Version name | `1.0.0-pre.1` |
| Version code | `2026122701` |
| Architecture | `arm64-v8a` only |
| Minimum Android | 7.0 (API 24) |
| Application ID | `com.follow.clash.dev` |
| Signing | Android Debug certificate (test builds only) |

SHA-256 of the APK:

```text
9e31e6359fb25a57f5d3cd289647108a3af835a94e7dd408f69638596e99ea0a
```

This is a **test build** signed with the Android Debug certificate and it uses the `.dev` application ID. It can overwrite earlier JiahaoClash/FlClash debug builds on the same device, but it is not suitable for a production listing and it will not replace an officially signed `com.follow.clash` installation. Enable installation from unknown sources for your file manager or browser if Android asks.

## Build from source

Requirements follow upstream FlClash: Flutter 3.50.3, a working Rust toolchain for the pinned Rust code, Go 1.27 and an Android SDK with NDK r28c. This fork targets Android only.

```bash
git clone --recursive https://github.com/xiejiahao111227/JiaHaoClash.git
cd JiaHaoClash
flutter pub get
flutter build apk --release --target-platform android-arm64
```

The APK lands in `build/app/outputs/flutter-apk/app-release.apk`. Upstream build documentation lives in `.agents/`.

## License and credits

- **JiahaoClash** is a modified fork of [FlClash](https://github.com/concord-net/FlClash), licensed under [GPL-3.0](LICENSE).
- [Concord](https://github.com/concord-net/concord) is the proxy engine; [prism_ui](https://github.com/chen08209/prism_ui) supplies the interface components. Each component keeps its own license.
- The FlClash, Concord and prism_ui authors are not responsible for this fork or for any modified build. Source for this fork is in this repository; when redistributing it or a modified version, keep the GPL-3.0 terms and copyright notices.
