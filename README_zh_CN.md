<div align="center">

<img src="assets/images/icon.png" alt="嘉豪Clash" width="88">

# 嘉豪Clash

基于 [FlClash](https://github.com/concord-net/FlClash) 的 Android 非官方改版：Apple Liquid Glass 默认主题、可选 HyperOS 皮肤、Android 16 实时活动通知，以及针对本改版重写的免责声明。

[English](README.md) · **简体中文**

[许可证](LICENSE) · [下载](#下载) · [与上游的区别](#与上游的区别) · [从源码构建](#从源码构建)

</div>

> **非官方修改版。** 本仓库是 `concord-net/FlClash` 的 fork，与 FlClash、Concord、prism_ui 原作者无从属、背书或支持关系；本软件自身不提供任何代理服务器、节点或订阅服务。项目以 GPL-3.0 发布，详见[许可证与来源](#许可证与来源)。

## 与上游的区别

本 fork 面向 Android 手机维护，基于 FlClash 上游 `main`。

- **默认 Apple Liquid Glass 皮肤**：默认主色为 iOS 蓝；可选 HyperOS 皮肤，使用独立的蓝色色板并默认关闭液态玻璃。两套皮肤定义在 `lib/common/theme_tokens.dart`，继续复用仓库自带的 `prism_ui` 组件，没有引入第三方 UI 库。
- **连续曲率圆角**：圆角仍使用内置的 `RoundedSuperellipseBorder` 与超椭圆 `AppShape` / `AppCorner`，皮肤 token 提供圆角比例与平滑度（`0.6`）。
- **Android 16 实时活动通知（Live Updates）**：使用 Android 16 标准的 `NotificationCompat` 提升通知接口，常驻 VPN 通知可被系统提升为超级岛/流体云；不接小米或 OPPO 私有接口，不引入 Shizuku。小岛显示出口国家/地区，大岛补充出口 IP、实时速率和连接计时；设置页“实时活动通知”可关闭并回退普通通知。
- **更简单的确认流程**：启动免责声明去掉“复述声明”输入框，改为阅读后勾选确认。
- **嘉豪Clash 品牌**：桌面、通知和窗口标题统一显示“嘉豪Clash”/“嘉豪Clash Debug”；移除左上角 `PRE` 角标；关于页去掉“其他贡献者”和 Telegram 入口。
- **独立免责声明与版本**：免责声明按本改版重写，说明这是基于 FlClash 的非官方修改版及其 GPL-3.0 关系；当前版本为 `1.0.0-pre.1`。

代理核心、路由规则、配置、订阅与 VPN 服务逻辑未改动；改动集中在 `lib/`、`android/`、`arb/` 与测试，具体见相对上游 `main` 的 `git diff`。

## 下载

**最新测试版：`v1.0.0-pre.1`**

- 仓库内 APK：[`artifacts/android/JiaHaoClash-1.0.0-pre.1-arm64-release.apk`](artifacts/android/JiaHaoClash-1.0.0-pre.1-arm64-release.apk)
- SHA-256 校验文件：[`artifacts/android/JiaHaoClash-1.0.0-pre.1-SHA256SUMS.txt`](artifacts/android/JiaHaoClash-1.0.0-pre.1-SHA256SUMS.txt)
- GitHub Release：<https://github.com/xiejiahao111227/JiaHaoClash/releases/tag/v1.0.0-pre.1>

| 项目 | 值 |
| --- | --- |
| 版本名 | `1.0.0-pre.1` |
| 版本号 | `2026122701` |
| 架构 | 仅 `arm64-v8a` |
| 最低 Android | 7.0（API 24） |
| 应用包名 | `com.follow.clash.dev` |
| 签名 | Android Debug 证书（仅测试用） |

APK 的 SHA-256：

```text
9e31e6359fb25a57f5d3cd289647108a3af835a94e7dd408f69638596e99ea0a
```

这是 **测试版**，使用 Android Debug 证书签名并采用 `.dev` 包名；可覆盖设备上此前的嘉豪Clash / FlClash Debug 包，但不是正式上架版本，也不能覆盖正式签名的 `com.follow.clash`。如系统提示，请在文件管理器或浏览器中允许“安装未知应用”。

## 从源码构建

依赖与上游 FlClash 一致：Flutter 3.50.3、与固定版本匹配的 Rust 工具链、Go 1.27，以及带 NDK r28c 的 Android SDK。本 fork 只面向 Android。

```bash
git clone --recursive https://github.com/xiejiahao111227/JiaHaoClash.git
cd JiaHaoClash
flutter pub get
flutter build apk --release --target-platform android-arm64
```

APK 输出到 `build/app/outputs/flutter-apk/app-release.apk`。上游构建说明见 `.agents/`。

## 许可证与来源

- **嘉豪Clash** 是基于 [FlClash](https://github.com/concord-net/FlClash) 的修改版，以 [GPL-3.0](LICENSE) 发布。
- [Concord](https://github.com/concord-net/concord) 是代理内核；[prism_ui](https://github.com/chen08209/prism_ui) 提供界面组件，各自遵循其原有许可证。
- FlClash、Concord、prism_ui 的原作者不对本 fork 或任何修改版负责。本 fork 的源码在本仓库中；再分发本仓库或其修改版时，请遵守 GPL-3.0 并保留原有版权声明。
