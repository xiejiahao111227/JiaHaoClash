# 嘉豪Clash（JiaHaoClash）

一款面向 Android 手机与 Windows 电脑的、基于 Concord 内核的网络代理客户端。

**本项目是基于开源项目 [FlClash](https://github.com/concord-net/FlClash)（GPL-3.0，原作者及贡献者）修改而来的非官方衍生版本。** 本仓库与 FlClash、Concord、prism_ui 原作者无从属、背书或支持关系；本项目自身不提供任何代理服务器、节点或订阅服务。

**下载 1.2.2 测试版（v1.2.2-pre.1，Android + Windows）：**

- Android：[JiaHaoClash-1.2.2-pre.1-arm64-release.apk](JiaHaoClash-1.2.2-pre.1-arm64-release.apk)（仓库根目录，57,676,148 字节）· [直接下载 APK（GitHub Release）](https://github.com/xiejiahao111227/JiaHaoClash/releases/download/v1.2.2-pre.1/JiaHaoClash-1.2.2-pre.1-arm64-release.apk)
- Windows：[JiaHaoClash-1.2.2-pre.1-windows-amd64-setup.exe](JiaHaoClash-1.2.2-pre.1-windows-amd64-setup.exe)（74,904,064 字节，约 71.4 MB）· [直接下载 Windows 安装程序](https://github.com/xiejiahao111227/JiaHaoClash/releases/download/v1.2.2-pre.1/JiaHaoClash-1.2.2-pre.1-windows-amd64-setup.exe)
- [SHA-256 校验文件](JiaHaoClash-1.2.2-pre.1-SHA256SUMS.txt)（同时包含 APK 与 Windows 安装程序）· [Release 页面](https://github.com/xiejiahao111227/JiaHaoClash/releases/tag/v1.2.2-pre.1)
- **1.2.2 测试版（v1.2.2-pre.1）**：重新接回 Android 16 实时活动通知（小米 HyperOS 超级岛、OPPO ColorOS 流体云等标准提升通知），修复 1.2.0 中该功能缺失的问题。这是 GitHub **Pre-release 测试版**，不设为 Latest；默认稳定通道仍指向 `v1.2.0`，请手动下载测试并反馈。
- 当前正式版（稳定通道、Latest）为 `v1.2.0`：[Release v1.2.0](https://github.com/xiejiahao111227/JiaHaoClash/releases/tag/v1.2.0)；历史版本保留在各自 Release。

## 与上游的差异

本仓库不是一次简单改名或换色。相对上游 `concord-net/FlClash`（fork 时 `main` 为 `3bd22c49e67c1ae805a6278d102bd317435ad844`；1.2.0 已同步到上游 `7fe521aa8125e8c4d75bacdaeb2084bf137f00a3`）的具体修改如下：

| 项目 | 说明 |
| --- | --- |
| 应用显示名 | `lib/common/constant.dart` 新增 `displayName = '嘉豪Clash'`；Android `strings.xml` 的 `app_name` 改为「嘉豪Clash」，`service_channel_name` 改为「嘉豪Clash 服务」；`android/app/src/debug/AndroidManifest.xml` 的桌面和服务标签改为「嘉豪Clash Debug」；默认通知标题改为「嘉豪Clash」。窗口标题、自动启动条目、错误页标题和关于页标题同步使用 `displayName` |
| 内部技术标识 | `appName = 'FlClash'`、包名 `com.follow.clash.dev`、`com.follow.clash.action.*` 广播动作、数据目录、socket 名等全部保持不变，避免覆盖旧版数据或让系统组件、快捷方式失效 |
| 环境角标 | `AppEnvManager` 的 `_bannerMessage` 和 `Banner` 移除，任意构建都不再显示 `PRE` / `DEBUG` / `DEVELOPER` 角标；开发者构建的窗口标题仍带 `Developer` 后缀 |
| 默认主题 | 默认主色由上游红 `0xFFF44847` 改为 iOS 蓝 `0xFF007AFF`；`defaultPrimaryColors` 第二色由 `0xFF007AFF` 改为 `0xFF5AC8FA`；`ThemeProps.liquidGlass` 默认值由 `none` 改为 `ultra`（1.0.6 起默认就是极致液态玻璃，另可选 `standard` / `none`）；`ThemeProps.skin` 默认 `appleLiquidGlass` |
| 皮肤系统 | 新增 `lib/common/theme_tokens.dart`（`AppThemeTokens`）和 `ThemeSkin` 枚举（`appleLiquidGlass` / `hyperOs`）。`ThemeProps.applySkin()` 切换皮肤时一并写入该皮肤的默认主色、色板、`ColorStyle` 与 `LiquidGlassMode`，`themeMode`、`pureBlack`、`fontFamily` 等其他主题设置不动 |
| 主题页 | `lib/views/theme.dart` 新增「皮肤」选择组（`PreviewChoiceGroup<ThemeSkin>`），带 Apple Liquid Glass / HyperOS 两套实时小预览；`lib/views/theme_color.dart` 的「是否为默认色」判断和重置逻辑按当前皮肤的 token 计算，删除主色时也回退到当前皮肤主色而不是全局默认色；`lib/views/theme_summary.dart` 增加皮肤标签；`lib/common/l10n_labels.dart` 增加皮肤名称本地化 |
| 圆角 token | `AppThemeTokens` 定义了 `cornerScale`（Apple 为 `1`，HyperOS 为 `0.75`）和 `cornerSmoothing`（两者均为 `0.6`）。**当前版本这两个值只存在于 token 与测试中，尚未接入实际圆角渲染**；界面圆角仍完全由内置 `prism_ui` 的超椭圆 `AppShape` / `AppCorner` 绘制，没有引入第三方 UI 库 |
| 老配置迁移 | `lib/database/migration.dart` 的 `_followDefaultColor` 适配了新默认色：仍停留在历史 iOS 蓝默认值及其配套色板的用户，升级后跟随新的 `defaultPrimaryColors`；自定义过主色的用户保留原主色，只把新默认主色补进色板。升级步骤 10（`_adoptUltraGlass`）把仍保存为 `standard` 的配置一次性提升为 `ultra`，让老用户升级后也能直接获得满血液态玻璃；显式保存了 `none` 的继续关闭玻璃，老配置缺少 `skin` 时按 `appleLiquidGlass` 读取，缺少 `liquidGlass` 时按 `ultra` 读取，旧布尔 `true` 也读作 `ultra`。升级步骤 11（`_reEnableAutoCheckUpdate`，1.0.9）把旧版本里被「不再提示」关掉的 `autoCheckUpdate` 一次性恢复为 `true`；之后用户手动关闭仍会被尊重，不会再次覆盖 |
| 已有安装的旧红色 | 如果设备里已经保存了上游旧默认红 `0xFFF44847`，不会被强制改色。想要新的默认蓝，在「主题 → 皮肤」切换一次皮肤，或在主题颜色页点一次重置 |
| 实时活动通知（Android 16，1.2.2 测试版恢复） | `NotificationModule.kt` 使用 `NotificationCompat` 常驻通知（`setOngoing(true)`），在 `Build.VERSION.SDK_INT >= 36` 且 `NotificationManagerCompat.canPostPromotedNotifications()` 返回 true 时，使用标准提升接口：`setRequestPromotedOngoing(true)`、`setShortCriticalText(...)`、`NotificationCompat.ProgressStyle()`、`setUsesChronometer(true)` 与启动时间戳。未接小米 / OPPO 私有接口，未引入 Shizuku；一套实现同时面向 HyperOS 超级岛、ColorOS 流体云及其他支持标准接口的厂商 |
| 实时活动展示 | 小岛（`shortCriticalText`）优先显示出口探测命中的节点名（如 `Tokyo 01`），拿不到节点名时回退到出口国家/地区的国旗 emoji 与两位代码（如 `🇯🇵 JP`），再回退到速率文本；大岛正文显示「节点名 · 地区 · 速率」，任一项为空时自动省略，副标题为「嘉豪Clash · 出口 IP」，计时从 VPN 通知模块启动时算起。节点名由 host `probes` 的 `outbounds[""].node` 提供（出口探测 `chains` 首项） |
| 通知回退与权限 | `android/app/src/main/AndroidManifest.xml` 新增 `POST_PROMOTED_NOTIFICATIONS` 权限。系统低于 Android 16、系统未允许提升、或用户关闭开关时，自动清除计时、副标题、`ProgressStyle` 与提升请求，回到普通常驻通知 |
| 开关与数据链路（1.2.2 测试版） | `AppSettingProps.liveUpdates` 默认 `true`，Android 设置「启动」分组有「实时活动通知」开关；host 把该设置写入 `service_look`（并带更新提示文案），`ServiceState` 转为 `NotificationParams.liveUpdates`；`SharedState` 含 `liveUpdates` 与本地化更新文案。出口信息经 `ServiceConfig.liveExit`（`LiveExit`）交给 `NotificationModule` |
| 出口探测联动（1.2.2 测试版） | `HostLink` 解析 `probes.outbounds[""]` 的 `found`（地区、IP）与 `node`；VPN 运行且 `liveUpdates` 开启时，原生客户端发送 `probe.watch {shown:false, live:true, outbounds:[""]}`，host 的 `Routed` 在无 Flutter 界面时仍持续跟随路由并探测出口；停止、暂停、关闭开关或 host 重连时更新或撤下。`LiveActivity` 把出口、设置与 `app_update` 主题汇入 `ServiceConfig` 和 `UpdateLiveUpdate` |
| 灵动岛显示节点名 | 沿用 1.0.8 起的约定：显示出口 IP 探测返回的 `chains` 首项，而不是用户当前选中的策略名。1.2.2 中由 host 在 `probes.outbounds[""].node` 直接提供（`routed.rs` 的 `Told.node`），刷新/切换时保留最近已知节点名，探测失败时回退地区再回退速率；`NotificationModule` 的 `islandTexts()` 仍负责拼出小岛/大岛文案 |
| 免责声明确认 | `lib/views/disclaimer.dart` 删除 `_Restatement` 枚举、复述输入框和远程焦点适配分支：点击「同意」后统一弹出 `_ConsentDialog`，阅读声明并勾选确认框后才算同意，任何其他关闭方式都按拒绝处理 |
| 免责声明文本 | 7 种语言（`arb/intl_{en,es,fr,ja,ko,ru,zh}.arb`）的声明重写为「基于 FlClash 的非官方修改版」：软件性质、使用说明、责任限制、开源协议等段落明确嘉豪Clash维护者、FlClash 上游作者、Concord / prism_ui 的关系；不提供代理/节点/订阅服务的声明保留 |
| 关于页 | `lib/views/about.dart` 移除「其他贡献者」（June2、Arue）和 Telegram 入口；保留更新检查、更新通道，以及「项目 / 内核 / 界面」三个来源链接（「项目」现在指向本仓库 `xiejiahao111227/JiaHaoClash`） |
| 项目地址与更新 | `lib/common/constant.dart` 的 `repository` 从 `concord-net/FlClash` 改为 `xiejiahao111227/JiaHaoClash`：关于页「项目」链接、更新检查、发布页和下载地址全部走本仓库。Android 更新检查改为查找 `JiaHaoClash-<版本>-arm64-release.apk` 与 `JiaHaoClash-<版本>-SHA256SUMS.txt`（`lib/common/release_asset.dart` 的 `updateAssetName` / `updateChecksumsName`）；下载后必须通过校验文件里的 SHA-256 校验才会进入安装。更新弹窗的发布说明回退解析 `parseReleaseBody` 增加了编号列表支持：Release 中「本次更新」用 `flclash:changelog:begin` / `flclash:changelog:end` 注释包住即可显示。安装权限与重启提示的 7 种语言文案也从 FlClash 改为嘉豪Clash / JiahaoClash |
| 更新实时活动（岛） | `UpdateLiveUpdate.kt`（通知 id `2`、频道 `FlClashUpdate`，独立于 VPN 通知 id `1`）由原生 `LiveActivity` 驱动，不再通过 Dart `AppPlugin`。host `app_update` 主题新增 `available`：Dart `UpdateAction` 在更新弹窗打开时发 `app_update.offer`，取消/关闭/下载失败时发 `app_update.dismiss` 清除；`downloading` 与 `ready` 直接来自 host 的下载进度。全部复用 Android 16 标准 `NotificationCompat` 提升通知接口（`setRequestPromotedOngoing`、`ProgressStyle` 确定/不确定进度、`setShortCriticalText`、`setOngoing`），点通知打开 APP；`liveUpdates` 开关与 `POST_PROMOTED_NOTIFICATIONS` 权限沿用。Android 16 以下或系统不允许提升时静默跳过；APP 内进度、横幅和系统 DownloadManager 通知仍照常工作 |
| 新版本药丸提醒（位于仪表盘顶部操作栏） | 位于仪表盘顶部操作栏、编辑按钮左侧（与下载进度胶囊 `LiveStatusButton` 同一区域）：`lib/views/dashboard/widgets/update_available_pill.dart` 的 `UpdateAvailablePill` 监听 `appUpdateReleaseProvider`，发现新版本且不处于 `UpdateDownload` 状态时显示——`statusBadgeStyle` 主色胶囊、更新图标 + 「有新版本」文案（7 种语言 `newVersionAvailable`）；点按调用 `openAvailableUpdate()` 重新打开更新弹窗，处于下载 / 已就绪状态时打开实时状态面板；`UpdateDownload` 状态（下载中 / 已就绪）下该药丸隐藏，同一位置由 `LiveStatusButton` 显示进度百分比或「更新已就绪」胶囊；`appUpdateReleaseProvider`（`lib/providers/app.dart`）保留最近一次检查到的新版本，`UpdateAction` 发现新版本时写入、检查已是最新时清空。`lib/views/dashboard/dashboard.dart` 的 `statusActions` 依次放入 `UpdateAvailablePill` 与 `LiveStatusButton`（均在编辑态隐藏），`lib/views/dashboard/widgets/widgets.dart` 导出新组件。1.0.10 起移除了 1.0.7–1.0.9 放在配置卡片「自定义」来源标签旁的旧位置（`ProfilesCard` 恢复原样），不再依赖「自定义」来源标签或配置是否有到期时间 |
| 药丸提醒与自动检查（1.0.9） | 自动检查弹窗里的「不再提示」不再把 `autoCheckUpdate` 关掉：`UpdateAction` 只把该版本的 tag 记到 `Preferences`（`dismissedUpdateTag`，`lib/common/constant.dart` / `lib/common/preferences.dart`）并跳过这个版本的自动弹窗，自动检查继续运行并写入 `appUpdateReleaseProvider`，因此重启后仪表盘顶部操作栏的「有新版本」药丸仍会出现；手动检查更新或点药丸仍会弹出更新弹窗；出现更新的版本 tag 时会重新弹一次提示。`UpdateAction._loadDismissedTag()` 在有自动检查结果时读取已忽略的 tag，`_rememberDismissedTag()` 持久化当前 tag；`Migration.upgradeVersion` 从 10 升到 11，新增 `_reEnableAutoCheckUpdate` 把旧配置里已被关掉的 `autoCheckUpdate` 一次性恢复为 `true`，之后用户手动关闭仍保持关闭 |
| 版本、安装包与文档 | `pubspec.yaml` 当前测试版 `1.2.2+2027010201`（Android `versionName=1.2.2`、`versionCode=2027010201`）；仓库根目录放 `JiaHaoClash-1.2.2-pre.1-arm64-release.apk`、`JiaHaoClash-1.2.2-pre.1-windows-amd64-setup.exe` 与 `JiaHaoClash-1.2.2-pre.1-SHA256SUMS.txt`；`v1.2.2-pre.1` 为测试版（Pre-release，不设为 Latest），`v1.2.0` 为当前正式版（Latest，同时包含 Android 与 Windows）；之前的 `v1.0.9`、`v1.0.8`、`v1.0.7`、`v1.0.6`、`v1.0.1`、`v1.0.1-pre.1`、`v1.0.0`、`v1.0.0-pre.2`、`v1.0.0-pre.1` 安装包保留在各自的 Release 附件中；`README.md` 为唯一中文主文档（重复的 `README_zh_CN.md` 已删除） |
| 测试 | 新增 `test/common/theme_tokens_test.dart`、`test/models/theme_props_test.dart`、`test/views/theme_skin_test.dart`；更新 `dialog_test`、`app_title_test`、`launch_test`、`migration_test`、`config_test`、`state_derived_test`、`theme_test`；更新测试 `app_update_test`、`release_asset_test`、`helpers_test`、`request_test`、`update_dialog_test` 覆盖 JiaHaoClash 资产命名、仓库 URL、编号列表发布说明、下载校验以及上岛状态 `available → downloading → ready → clear`；Android 侧更新 `ServiceStateMachineTest`、`SharedStateTest`、`ServiceConfigTest`；新增 `android/app/build.gradle.kts` 对 `libs.androidx.core` 的直接依赖，确保 app 模块能用 Android 16 通知提升 API；1.0.7 新增 `test/widgets/update_available_pill_test.dart`、`test/views/dashboard/update_pill_layout_test.dart`，覆盖药丸显隐、重新打开更新提示与窄屏/大字号/紧凑/桌面卡片布局；1.0.8 更新 `test/core/service_probe_test.dart`、`test/providers/outbound_ip_test.dart`、`test/providers/state_derived_test.dart`、Android `SharedStateTest` / `ServiceStateMachineTest`，并新增 `android/tests/service/NotificationTextTest.kt`，覆盖出口节点名提取与保留、写入 `SharedState.exitNodeName` 以及灵动岛文案；1.0.9 更新 `test/widgets/update_dialog_test.dart`、`test/widgets/update_available_pill_test.dart`、`test/common/preferences_test.dart`、`test/database/migration_test.dart`，覆盖「不再提示」保留自动检查与重启后静默检查仍显示药丸、手动/点药丸重新弹窗、忽略 tag 持久化与迁移恢复默认开启；1.0.10 更新 `test/widgets/update_available_pill_test.dart` 为顶部操作栏药丸状态测试，新增 `test/views/dashboard/update_pill_header_test.dart` 验证药丸位于编辑按钮左侧、下载中让位给进度胶囊，并移除旧的 `test/views/dashboard/update_pill_layout_test.dart` |

代理核心 `concord/`、界面组件 `plugins/prism_ui/` 保持上游固定版本（分别为 `c6d556a108df6e2127832515b945c9c2cc086fa1` 与 `e5ade9163d68d64f653ab2a76811056a7a569370`）。所有改动集中在 `lib/` 的界面、配置模型、状态投影与本地化，`android/` 的通知展示和参数传递，`services/host/` 的实时活动状态透传，`arb/`、测试、文档与仓库内安装包；没有修改代理核心（`concord/`）与节点解析逻辑，没有引入新的第三方 UI 依赖。为恢复实时活动，1.2.2 对 host 的 `service_look`、`probes`、`app_update` 做了增量字段/指令，并重写了 Android 侧的 HostLink、LiveActivity 与 NotificationModule 驱动方式。

### 两套皮肤的具体配色

| 项 | Apple Liquid Glass（默认） | HyperOS（中文界面标签「澎湃 OS」） |
| --- | --- | --- |
| 主色 | `0xFF007AFF` | `0xFF3482FF` |
| 可选色板 | `defaultPrimaryColors`（首色 `0xFF007AFF`，第二色 `0xFF5AC8FA`） | `0xFF3482FF`、`0xFF00A8E8`、`0xFF12B886`、`0xFFFF8A00`、`0xFFFFC300`、`0xFFE5484D`、`0xFF8E8E93` |
| `ColorStyle` | `vivid` | `tinted` |
| 液态玻璃 | `ultra`（默认满血档） | `none` |
| `cornerScale` / `cornerSmoothing` | `1` / `0.6` | `0.75` / `0.6`（当前未接入渲染） |

## 功能范围

上游 FlClash 的代理与配置能力全部保留，本 fork 只改界面与通知相关部分：

- **代理与规则**：Concord 内核、规则分流、代理组、延迟测试、TUN / VPN 服务、系统代理（沿用上游实现，功能未改）
- **配置管理**：订阅链接或文件导入、内置编辑器、覆写脚本、自定义规则 / 代理 / 代理组
- **实时观测**：连接、请求、DNS 查询、日志、流量统计
- **界面与主题**：`prism_ui` 组件、动态取色、浅色 / 深色 / 纯黑、字体、背景模糊；本 fork 新增皮肤选择并默认启用 Apple Liquid Glass
- **备份与恢复**：WebDAV 与本地文件
- **Android 专属**：VPN 前台服务、快捷设置磁贴、分应用代理、Android TV、通知栏停止按钮；本 fork 新增 Android 16 实时活动通知
- **平台范围**：上游代码同时支持 Android、Windows、macOS 和 Linux；本 fork 打包并验证 Android 手机端与 Windows x64 桌面端（安装程序）。Windows 端采用与手机版相同的 Flutter / prism_ui 界面，并支持应用内检测更新、下载校验安装与静默升级；Windows 版与 Android 一同发布：`v1.2.0` 为当前正式版（Latest）；`v1.2.2-pre.1` 为带实时活动恢复的测试版（Pre-release，不设为 Latest）；macOS / Linux 没有构建和验证

## 下载与安装

**当前正式版（稳定通道）：`v1.2.0`**

- 仓库根目录 APK：[`JiaHaoClash-1.2.2-pre.1-arm64-release.apk`](JiaHaoClash-1.2.2-pre.1-arm64-release.apk)（57,676,148 字节，测试版）；`v1.2.0` 正式版 APK 见对应 Release 资产
- GitHub Release（1.2.2 测试版）：<https://github.com/xiejiahao111227/JiaHaoClash/releases/tag/v1.2.2-pre.1>（Pre-release，不设为 Latest）
- GitHub Release（当前正式版）：<https://github.com/xiejiahao111227/JiaHaoClash/releases/tag/v1.2.0>（正式版，Latest）
- 历史版本：<https://github.com/xiejiahao111227/JiaHaoClash/releases/tag/v1.0.9>、<https://github.com/xiejiahao111227/JiaHaoClash/releases/tag/v1.0.8>、<https://github.com/xiejiahao111227/JiaHaoClash/releases/tag/v1.0.7>、<https://github.com/xiejiahao111227/JiaHaoClash/releases/tag/v1.0.6>、<https://github.com/xiejiahao111227/JiaHaoClash/releases/tag/v1.0.1>、<https://github.com/xiejiahao111227/JiaHaoClash/releases/tag/v1.0.1-pre.1>、<https://github.com/xiejiahao111227/JiaHaoClash/releases/tag/v1.0.0>，以及更早的 `v1.0.0-pre.2`、`v1.0.0-pre.1` 均保留在各自 Release 附件中

| 项目 | 实测值 |
| --- | --- |
| 版本名 `versionName` | `1.2.0` |
| 版本号 `versionCode` | `2027010103` |
| 应用包名 | `com.follow.clash.dev` |
| 签名 | Android Debug 证书（仅测试用） |
| 最低系统 | Android 7.0（API 24） |
| `targetSdk` / `compileSdk` | 37 / 37 |
| APK 内 ABI | `arm64-v8a`（12 个 `.so`）、`armeabi-v7a`（5 个）、`x86_64`（5 个），共 22 个 |
| APK 大小 | 57,654,928 字节（约 55.0 MB） |

> **关于文件名里的 `arm64`**：文件名沿用构建脚本的 `JiaHaoClash-…-arm64-release.apk` 命名，但用 `aapt2 dump badging` 和压缩包内容实测，APK 里仍有 `arm64-v8a`、`armeabi-v7a`、`x86_64` 三套 native 库，并不是只含 arm64。上一版 README 写「仅 arm64-v8a」是错的，这里更正。

APK 的 SHA-256：

```text
f6cb515017e3acb35cde31294e319ce04a38574f1f3c0d8d1893132730eff536
```

**1.2.2 测试版（v1.2.2-pre.1）实测值**：`versionName=1.2.2`、`versionCode=2027010201`、应用包名 `com.follow.clash.dev`、Debug 证书、三套 ABI；APK 57,676,148 字节，SHA-256 `49386ee3b7e3266154a6f9659981da4f642004bc9c3a581beccd277d10ab5aa8`。

这是 **1.2.0 正式版（当前稳定版）**：在 1.1.0 的基础上同步上游 FlClash 最新代码（上游基线 `7fe521aa`，169 个上游提交），并修复 1.1.0 反复提示更新的已知问题。1.2.2 测试版（`v1.2.2-pre.1`）在此基础上恢复了 Android 16 实时活动通知，当前以 Pre-release 测试版形式提供。「有新版本」药丸位于**仪表盘顶部操作栏、编辑按钮左侧**（原先放在配置卡片「自定义」来源标签旁的旧位置已移除）。发现新版本时，这里会显示带更新图标的「有新版本」药丸；点按可重新打开更新弹窗，若正在下载或已就绪则打开实时状态面板；下载中 / 已就绪时药丸隐藏，同一位置由实时状态胶囊显示进度百分比或「更新已就绪」。1.0.9 的「不再提示」只跳过该版本自动弹窗、不关闭自动检查并恢复旧配置默认开启的修复，1.0.8 的灵动岛显示出口节点名、1.0.7 的药丸、1.0.6 的默认 Apple Liquid Glass 极致（`ultra`）档位与迁移步骤 10，以及 1.0.1 的更新上岛、下载进度、SHA-256 校验等改动全部包含。GitHub Release 为 Latest，默认稳定通道和预发布通道都会收到。使用 Android Debug 证书签名并采用 `.dev` 包名：可以直接覆盖设备上旧的嘉豪Clash / FlClash Debug 包（包括 `1.0.9`、`1.0.8`、`1.0.7`、`1.0.6`、`1.0.1`、`1.0.1-pre.1`、`1.0.0`、`pre.2`、`pre.1`），不能覆盖正式签名的 `com.follow.clash`，也不适合作为正式上架分发包。安装时如果系统拦截，请在文件管理器或浏览器里允许「安装未知应用」。

当前仓库根目录 APK 为 1.2.2 测试版 `JiaHaoClash-1.2.2-pre.1-arm64-release.apk`（57,676,148 字节）；1.2.0 正式版 APK 为 57,654,928 字节，保留在 `v1.2.0` Release。两者都超过 GitHub 建议的 50 MB 但低于 100 MB 硬限制，Release 附件与仓库内文件的 SHA-256 一致。

### Windows 电脑版（当前正式版 1.2.0）

- 1.2.2 测试版安装程序：`JiaHaoClash-1.2.2-pre.1-windows-amd64-setup.exe`（74,904,064 字节，约 71.4 MB），SHA-256 `6a16542ca38924c3c05f9311709ed749448d5447d2d4b38b8fe7c0b374a3d519`；这是 Pre-release 测试包，不设为 Latest。
- 1.2.0 正式版文件：`JiaHaoClash-1.2.0-windows-amd64-setup.exe`（74,912,256 字节，约 71.4 MB），从 [v1.2.0 正式版 Release](https://github.com/xiejiahao111227/JiaHaoClash/releases/tag/v1.2.0) 下载；SHA-256：

  ```text
  000b5d56fdf862619e99c591c2f4ab6fb7cbff383be99841e907c2a6809a7e2f
  ```

- 上面的 1.2.0 条目是 **Windows 正式版**，随 `v1.2.0` 正式版发布（设为 Latest）；同一 Release 同时提供 Android 正式包 `JiaHaoClash-1.2.0-arm64-release.apk`，稳定通道与预发布通道都会收到 `v1.2.0`。1.2.2 测试版安装程序对应 `v1.2.2-pre.1` Pre-release，预发布通道可检测到，稳定通道不会收到。
- 安装向导：Prism 风格欢迎 / 安装中 / 完成页（深/浅色跟随系统）。**「安装位置」旁新增「浏览…」按钮，点击直接打开 Windows 原生文件夹选择窗口（`IFileOpenDialog` 文件夹模式，标题「选择嘉豪Clash 的安装位置」，确认按钮「选择此文件夹」）**；选中后自动回填完整路径并按该目录安装，也可以直接输入路径或点「恢复默认路径」。安装器标题栏、欢迎页和完成页会显示版本号。
- 路径校验：必须是带盘符的绝对路径，拒绝 Windows 非法字符、系统目录（Windows / Program Files / Program Files (x86) / ProgramData）和已存在的文件；路径包含空格与中文已实测可正常安装。安装失败页会显示错误代码和日志路径，并提供「打开日志」。
- 自动识别旧版本：安装器读取 HKCU 卸载项，检测到已安装的嘉豪Clash 时自动填入原安装位置，显示「覆盖升级」/「重新安装」标记，主按钮变为「升级安装」/「重新安装」，并说明会保留配置。实测从 1.1.0 覆盖升级到 1.2.0 后，`%APPDATA%\JiaHaoClash\JiaHaoClash` 中的配置保留。
- 默认安装到 `%LOCALAPPDATA%\Programs\JiaHaoClash`，无需管理员权限；创建开始菜单与桌面快捷方式，并注册卸载项（设置 → 应用 → 已安装的应用，或安装目录里的 `unins000.exe`）。卸载时可选择同时删除配置。安装包内包含 `host/FlClash.exe`（常驻宿主进程）和 `bin/flc.exe`（命令行工具）。
- 安装后应用内更新：与安卓版共用更新弹窗与「有新版本」药丸。Windows 安装版检查到新版本后下载 `JiaHaoClash-<版本>-windows-amd64-setup.exe`，用同一份 `JiaHaoClash-<版本>-SHA256SUMS.txt` 的 Windows 条目做 SHA-256 校验，再以静默模式运行安装程序覆盖安装并自动重启。预发布通道会同时检查校验文件和当前平台的安装包（Windows 找 setup，Android 找 APK），缺少对应安装包的 Release 会被跳过。默认更新渠道为「正式版」，当前 Latest 即 `v1.2.0`，安装后会收到后续正式版更新。
- 系统要求：Windows 10 / 11 x64。安装程序未做代码签名，Windows SmartScreen 可能提示；选择「更多信息 → 仍要运行」即可。

## 网络请求与依赖上游服务器的功能

本 fork 自身没有服务器；除 GitHub Release 与第三方 IP 查询接口外，其余外部地址由用户配置。使用前应知悉：

- **应用内检查更新与「关于 → 项目」现在指向本 fork**：`lib/common/constant.dart` 的 `repository = 'xiejiahao111227/JiaHaoClash'`。更新检查在「稳定」通道访问 `https://api.github.com/repos/xiejiahao111227/JiaHaoClash/releases/latest`；在「预发布」通道访问 `/releases` 列表，失败时回退到 `github.com/xiejiahao111227/JiaHaoClash/releases.atom`。`lib/common/app_update.dart` 的发布页与下载地址、关于页的「项目」链接也都走这个仓库，不再访问上游 `concord-net/FlClash`。
- **新版本下载与校验**：Android 上先取 `https://github.com/xiejiahao111227/JiaHaoClash/releases/download/<tag>/JiaHaoClash-<version>-SHA256SUMS.txt`，再下载同目录的 `JiaHaoClash-<version>-arm64-release.apk`；文件 SHA-256 必须与校验文件条目一致，校验通过后才进入「更新已就绪」，由系统安装包安装流程接管。下载失败或文件缺失会提示并提供前往 Release 页面手动下载的入口。APK 当前只发布 `arm64-release` 这一个通用文件名（实际包含三套 ABI），所以所有 Android ABI 都请求同一个 APK。更新弹窗先显示 tag，再显示 Release 中 `本次更新` 的编号列表；如果以后改用上游的 `flclash:changelog:json` 块，则按分组标题显示。
- **更新信息与下载进度同步到实时活动（灵动岛 / 超级岛）**：`UpdateLiveUpdate.kt` 使用 Android 16 标准 `NotificationCompat` 提升通知接口（`setRequestPromotedOngoing(true)`、`setShortCriticalText(...)`、`ProgressStyle`、`setOngoing(true)`），通知 id 为 `2`、频道 `FlClashUpdate`，与 VPN 服务通知 id `1` 分开，点通知回到 APP。`UpdateAction` 在检查更新发现新版本时先发 `available`（标题“发现新版本”，正文带版本号）；用户确认下载后切到 `downloading`，按 DownloadManager 轮询回来的已下载字节数/总字节数更新确定进度与百分比，总大小未知时用不确定进度；SHA-256 校验通过后发 `ready`；用户关闭更新提示、取消下载、校验失败、丢弃安装包、开始安装或 APP 启动清理时发 `clear`。该功能受「实时活动通知」开关（`liveUpdates`，默认开启）控制，关闭时会同时停止出口 IP 探测并清除更新通知；仅当 Android 16+（API 36）、通知权限开启且 `NotificationManagerCompat.canPostPromotedNotifications()` 为真时才发布提升通知，否则静默跳过（APP 内进度、横幅与系统 DownloadManager 通知照常）。进度来自 Dart 每 500 ms 一次轮询，依赖 APP 进程存活；本 fork 没有为更新单独建前台服务。检查更新发现新版本后，该 Release 还会写入 `appUpdateReleaseProvider` 供仪表盘顶部操作栏的「有新版本」药丸显示，关闭弹窗不会清除；后续检查已是最新时清空并隐藏药丸。不产生新的网络请求，沿用上述 GitHub API 检查。
- **发布新版本的硬性约定**：tag 必须是 `vX.Y.Z` 或 `vX.Y.Z-pre.N`；GitHub Release 必须包含 `JiaHaoClash-<version>-SHA256SUMS.txt` 和当前平台的安装包（Android 为 `JiaHaoClash-<version>-arm64-release.apk`，Windows 安装版为 `JiaHaoClash-<version>-windows-amd64-setup.exe`），校验文件每行是 `<64 位十六进制 SHA-256><两个空格><文件名>`（也兼容空格加 `*` 的二进制标记与大写）。默认更新通道是「稳定」，GitHub 的 `/releases/latest` 会忽略带 `prerelease` 标记的 Release，因此正式版应在 GitHub 上发布为非 Pre-release 并设为 Latest（当前最新正式版是 `v1.2.0`，同时含 Android APK 与 Windows 安装程序；`v1.0.10` 为上一个 Android-only 正式版）；`v1.2.2-pre.1` 为本轮测试版，GitHub 上为 Pre-release、不设为 Latest；历史预发布 `v1.0.11-pre.1` 保留为 Pre-release。只有把更新通道切成「预发布」时，`/releases` 列表或 Atom 回退才会找到 Pre-release 版本；预发布通道的 API 与 Atom 回退都会检查校验文件和当前平台的安装包，缺少当前平台安装包的 Release 会被跳过，所以 PC-only 预发布不会推给 Android。缺少校验文件或命名不符的 Release 同样会被跳过，不会弹更新。`lib/common/release_asset.dart` 里的 `releaseAssetName` / `releaseChecksumsName` 仍按上游 `FlClash-...` 命名，供 `tool/package.dart` 和发布契约测试使用；应用内更新使用单独的 `updateAssetName` / `updateChecksumsName`，两者不要混用。
- **出口 IP 探测**：`lib/providers/outbound_ip.dart` 复用上游的 `OutboundIpProbe`，经 Core 通过当前路由访问 `lib/core/service_probe.dart` 里的 8 个第三方接口：`www.cloudflare.com/cdn-cgi/trace`、`api.ip.sb/geoip`、`ipinfo.io/json`、`ipwho.is`、`get.geojs.io/v1/ip/geo.json`、`api.country.is`、`api.ipquery.io/?format=json`、`ident.me/json`。本 fork 在 Android 上把该探测接入了实时活动通知：`liveUpdates`（默认开启）为 true 且 VPN 正在运行时，`AndroidManager` 会 watch 并 refresh 当前路由出口；停止 VPN 或关闭开关会取消 watch。这个开关条件不以 Android 版本或通知是否成功提升为前提，且实际探测仍受上游 `RoutedProbe` 的路由就绪、应用可见等条件约束；接口列表与结果取决于 Core 的探测实现，不保证每个接口都会访问。1.0.8 起，`parseOutboundIp()` 还会把探测结果 `chains` 的首项（Core 实际命中的出口节点名）保留到 `IpInfo.node`，随地区与 IP 一起经 `SharedState.exitNodeName` 送给原生通知；使用 `DIRECT` 出站时该值为 `DIRECT`。这些请求直接发往第三方，本 fork 没有自建代理或 IP 查询服务器。关闭「实时活动通知」可以停止本 fork 新增的这段监听，但不会删除上游原有的 IP 质量、仪表盘等探测入口。
- **订阅、WebDAV 与其他外部地址**：订阅链接、WebDAV 备份地址、外部控制端口等均由用户自行填写，沿用上游实现；本 fork 维护者不运营任何这类服务端。
- **统计与上报**：本修改版没有新增数据统计或崩溃上报 SDK；免责声明的相关表述沿用上游，网络行为以实际代码路径为准。

- **Windows 安装版更新**：Windows 安装版使用同一 GitHub Release 与同一份校验文件。Release 除校验文件外，还需上传 `JiaHaoClash-<version>-windows-amd64-setup.exe`，并在 `JiaHaoClash-<version>-SHA256SUMS.txt` 里写入一行 `<sha256>  JiaHaoClash-<version>-windows-amd64-setup.exe`（同一 Release 若也发布 Android 包，则再加一行 APK）。安装后的应用（可执行文件旁有 `unins000.exe`）在检查到新版本后按该名称下载、校验，再静默启动安装程序（`/SILENT /SUPPRESSMSGBOXES /NORESTART /SP- /updatefrom=<pid>`）；安装程序等待当前应用退出后覆盖安装并重新启动应用。预发布通道会检查当前平台安装包是否存在，缺少 Windows setup 的 Release 不会被 Windows 安装版选中。便携目录没有 `unins000.exe`，不会自动更新，只会打开 Release 页面。Windows 安装程序由 `windows/packaging/jiahao/` 的源码构建；安装向导的显示版本由构建时的 `APP_VERSION` 注入，正式版与预发布版共用 `pubspec.yaml` 的版本规则。

## 构建

本次构建与验证环境（Windows）：Flutter 3.50.3（stable，Dart SDK 约束 `>=3.10.0 <4.0.0`）、Go 1.27.3、Rust 1.100.0（`concord/rust-toolchain.toml` 固定）、Android SDK（NDK 28.2.13676358 / r28c，`compileSdk` 与 `targetSdk` 均为 37）。Flutter 构建与测试会由 `plugins/setup/hook/build.dart` 自动运行构建钩子：调用 Concord 的 `cargo run -p xtask -- dist` 构建 Core 与 Tailscale 库、`cargo build` 构建 Helper 与 host 宿主，并通过 native assets 构建 `plugins/bridge` 的 Rust 桥接库；Android 侧需要 `cargo`、`rustc`、对应 Go 版本与 NDK clang。环境不满足时 `flutter build` 或 `flutter test` 会在 hook 阶段失败，而不是在 Dart 编译阶段。

子模块的 `.gitmodules` 地址是 `git@github.com:` 形式，HTTPS 克隆时需要改写一次：

```bash
git clone https://github.com/xiejiahao111227/JiaHaoClash.git
cd JiaHaoClash
git -c url."https://github.com/".insteadOf=git@github.com: submodule update --init --recursive
flutter pub get
flutter build apk --release --target-platform android-arm64
```

产物输出到 `build/app/outputs/flutter-apk/app-release.apk`。当前仓库根目录的 APK 是用这条命令构建后复制为 `JiaHaoClash-1.2.2-pre.1-arm64-release.apk` 的；实测产物包含 `arm64-v8a`、`armeabi-v7a`、`x86_64` 三套 native 库，文件名里的 `arm64` 不代表单 ABI。

本 fork 维护 Android 手机端与 Windows x64 桌面端（安装程序）。Windows 端沿用上游桌面代码，安装程序相关源码在 `windows/packaging/jiahao/`：`installer_main.dart` 是基于 Flutter / prism_ui 的可见安装向导（与手机版同一套组件与配色），`inno_setup.iss` 是负责实际文件安装、快捷方式和卸载注册的静默 Inno Setup 核心，`launcher/` 是把它打包成单文件 `JiaHaoClash-<version>-windows-amd64-setup.exe` 的 Go 自解压启动器。本次用 Flutter 3.50.3、Inno Setup 6.7.4、Go 1.27.3 构建；在拥有完整 Visual Studio 的环境也可以直接按上游 `.agents/commands.md` 构建桌面 bundle。macOS / Linux 仍未构建和验证。

## 版本号与上游基线（单一来源）

| 项 | 定义位置 | 当前值 |
| --- | --- | --- |
| 程序版本 | `pubspec.yaml` 的 `version` | `1.2.2+2027010201`（1.2.2 测试版；`v1.2.0` 正式版为 `1.2.0+2027010103`） |
| 版本名 / 版本号 | Flutter 从 `version` 的 `+` 前后拆分，APK 实测 | `versionName = 1.2.2`；`versionCode = 2027010201` |
| 版本命名 | `ReleaseVersion` 规则与 Release 标签 | 正式版 `X.Y.Z`、预发布 `X.Y.Z-pre.N` 均可识别；当前正式标签 `v1.2.0`（Latest），本轮测试标签 `v1.2.2-pre.1`（Pre-release，不设为 Latest）；历史 `v1.1.0`、`v1.0.10`、`v1.0.9`、`v1.0.8`、`v1.0.7`、`v1.0.6`、`v1.0.1`、`v1.0.1-pre.1`、`v1.0.0` 等） |
| 上游基线 | fork 时的 `concord-net/FlClash` `main` | `3bd22c49e67c1ae805a6278d102bd317435ad844`（2026-12-23），1.2.0 同步至 `7fe521aa8125e8c4d75bacdaeb2084bf137f00a3`（2026-12-31） |
| 固定子模块 | 远端 fork 中保留的上游 gitlink | `concord` `c6d556a108df6e2127832515b945c9c2cc086fa1`；`plugins/prism_ui` `e5ade9163d68d64f653ab2a76811056a7a569370` |
| 构建环境固定值 | `.github/workflows/build.yaml` | Flutter `3.50.3`、Go `1.27.3`、NDK `r28c` |

- 改版本时只需要改 `pubspec.yaml` 的 `version`，再重新构建；APK 内的 `versionName` / `versionCode` 跟着变。当前 `versionCode` 采用上游脚本的 `YYYYMMDD` 格式；本轮 1.2.2 测试版为 `1.2.2+2027010201`，构建标签 `v1.2.2-pre.1`，Android、Windows 应用、安装器与关于页统一为 1.2.2（安装器显示标签 `v1.2.2-pre.1`）。
- **发版流程（应用内更新依赖以下约定，缺一项更新就会失败或找不到包）**：改 `pubspec.yaml` 的 `version` 并构建 → 把 `build/app/outputs/flutter-apk/app-release.apk` 复制为仓库根目录 `JiaHaoClash-<version>-arm64-release.apk` → 生成同名 `JiaHaoClash-<version>-SHA256SUMS.txt`（APK 一行；Windows 安装版再加一行 setup）→ 创建并推送 tag `v<version>` → 在 GitHub 创建同名 Release，上传 APK、Windows setup（如有）和校验文件；正式版不勾 Pre-release 并设为 Latest，预览测试版勾 Pre-release（并放到 `pre` 分支）→ 在 Release 说明的「本次更新」编号列表外包一层 `<!-- flclash:changelog:begin -->` / `<!-- flclash:changelog:end -->`，这样新版本弹窗会显示这些条目 → 最后同步更新 README 的下载表、版本号与 SHA。
- 仓库根目录的 APK 文件名、README 的下载表、`SHA256SUMS.txt` 和 GitHub Release 说明不会自动跟着改，发版时需要一起更新并重新上传 APK。当前 `v1.2.2-pre.1` 测试版按预发布流程发布为 Pre-release（不设为 Latest）；`v1.2.0` 正式版仍为 Latest（Android + Windows）；`v1.0.9`、`v1.0.8`、`v1.0.7`、`v1.0.6`、`v1.0.1`、`v1.0.1-pre.1`、`v1.0.0` 以及旧 `v1.0.0-pre.2`、`v1.0.0-pre.1` 的安装包保留在各自 Release。
- Windows 安装程序随 Release 发布：资产名 `JiaHaoClash-<version>-windows-amd64-setup.exe`，校验文件里追加该文件的 SHA-256；安装后的应用会用上述 Windows 更新流程。`v1.2.2-pre.1` 的 Windows 测试安装程序（74,904,064 字节，SHA-256 `6a16542ca38924c3c05f9311709ed749448d5447d2d4b38b8fe7c0b374a3d519`）上传到该 Pre-release；`v1.2.0` 的 Windows 安装程序（74,912,256 字节，SHA-256 `000b5d56fdf862619e99c591c2f4ab6fb7cbff383be99841e907c2a6809a7e2f`）保留在正式 Release；`v1.0.10` 正式 Release 不再包含 Windows 资产，旧的 1.0.10 Windows 测试包已移出交付目录。后续正式版或测试版发布时都要同步上传 Windows setup 并写入校验文件，否则 Windows 安装版检查到新版本后只能前往 Release 页面手动下载。
- 本 fork 的远端 `main` 在上游基线之上叠加：`4bc26bca`（`feat: 嘉豪Clash 1.0.0-pre.1`，63 个文件）以及后续的主题、更新、文档 / README 提交；上游后续的新提交不会自动合并进来。
- 上游同步不是自动的：以后合并上游新版时，需要重新对照 `ThemeProps`、皮肤、通知和免责声明的改动，避免新上游字段覆盖这里的默认值。

## 验证与已知限制

已经在本机做过的检查：

- `flutter --no-version-check analyze --no-fatal-infos`：`No issues found!`（1.2.2 测试版代码全量分析，39.5s）。
- Flutter 本轮相关测试：更新弹窗与实时活动操作、新版本药丸、host 探测/更新模型、配置模型等 6 个文件共 **104 项全部通过**；新增「打开更新弹窗时发送 `app_update.offer`、关闭时发送 `app_update.dismiss`」断言后，`update_dialog_test` 24 项全部通过（`.tooling/logs/test-live-dialog-1202.log`）。
- Rust host：官方接口生成测试 `the_app_knows_the_interface` 通过并重建了 `lib/host/generated/host_api.dart`；定向运行 `app_update` 23 项、`probes` 37 项、`settings` 2 项、`service_look` 1 项全部通过。完整 host 测试 `1005 passed / 26 failed / 2 ignored`，26 项失败均为 Windows 环境下的平台/路径断言（例如 `probes/final.yaml` 与 `probes\final.yaml` 分隔符不同、macOS keychain 测试），与本次改动无关。
- Android 原生：`LiveActivityTest` 4 项、`SharedStateTest` 8 项、`ServiceConfigTest` 4 项、`NotificationTextTest` 3 项及 `service` 模块 36 项全部通过；`:app:testDebugUnitTest` 56 项中 1 项上游 `SystemWorkTest.only the file of a listed download is installed` 因 Windows 路径分隔符（期望 `/apk`、实际 `\apk`）失败，与本次无关。
- 本地 `v1.2.2-pre.1` APK 57,676,148 字节，SHA-256 `49386ee3b7e3266154a6f9659981da4f642004bc9c3a581beccd277d10ab5aa8`（`aapt2` 核对 `versionName=1.2.2`、`versionCode=2027010201`、`label=嘉豪Clash`、三套 ABI；`libapp.so` 只含 `v1.2.2-pre.1`、不含 `v1.2.0` 或 `v1.1.0-pre.1`；含 `POST_PROMOTED_NOTIFICATIONS` 权限）；Windows 测试安装程序 74,904,064 字节，SHA-256 `6a16542ca38924c3c05f9311709ed749448d5447d2d4b38b8fe7c0b374a3d519`；`JiaHaoClash-1.2.2-pre.1-SHA256SUMS.txt` 同时包含两条。
- 1.2.0 正式版历史验证记录保留：APK 57,654,928 字节 / SHA-256 `f6cb5150…`，Windows 74,912,256 字节 / SHA-256 `000b5d56…`；1.2.0 实机完成 host/Core 启动与 `host.hello`，并在发布后以真实 GitHub Latest 检查未再提示更新。
- 旧 Windows 1.0.10 实机验证记录（安装、启动、更新提示与卸载）保留在本报告历史中；1.0.10 的 Windows 安装包不再属于正式版资产。

已知限制与未验证项：

- **1.1.0 反复提示更新的已知问题（1.2.0 已修复）**：1.1.0 的 Android 与 Windows 安装包误用 `RELEASE_TAG=v1.1.0-pre.1` 构建，应用把已安装版本识别成 `1.1.0-pre.1`，而线上 Latest 是 `1.1.0`，因此更新到 1.1.0 后仍一直提示更新；1.2.0 已用 `RELEASE_TAG=v1.2.0` 构建，安装后不会再提示更新；1.2.2 测试版沿用同一修复。
- **Android 16 实时活动通知（小米超级岛 / OPPO 流体云）在 1.2.2 测试版恢复**：1.2.0 同步上游时该功能缺失；1.2.2 已按新架构由原生 `HostLink` + `LiveActivity` 重新接回，默认开启，并恢复「实时活动通知」开关。仍需用户在支持 Android 16 标准提升通知的 HyperOS / ColorOS 真机上验收显示效果；未接厂商私有接口，也不保证所有机型都会提升为岛。

- **实时活动通知（VPN 与更新）未在 Android 16 真机验证**：本轮已确认 Kotlin 原生代码编译通过、APK 构建成功、`LiveActivityTest` 4 项与 `NotificationTextTest` 3 项等 JVM 单测通过、`POST_PROMOTED_NOTIFICATIONS` 权限在 APK 内，且 `liveUpdates` 开关、暂停/停止回退和通知清除逻辑均有测试覆盖；但当前环境没有 Android 16 的 HyperOS / ColorOS 真机，系统是否把通知提升为超级岛 / 流体云、各厂商 SystemUI 的显示与动画细节，需要用户实测。
- **完整测试套件没有整体跑完**：本轮运行了 Flutter 相关 6 个测试文件（104 项，全部通过）；Rust host 定向测试通过，完整 host 测试 1005 通过 / 26 项 Windows 环境断言失败；Android 原生 `:app` 56 项中 1 项 Windows 路径断言失败，`service` 模块 36 项通过；未整体重跑全部 Flutter 测试套件，未在 Android 16 真机或模拟器验证超级岛/流体云。
- **更新通道与历史版本**：当前最新正式版是 `v1.2.0`（含 Windows PC 端，同时附带 Android 1.2.0 正式包），GitHub Release 为 Latest，稳定通道与预发布通道都会收到。`v1.1.0`、`v1.0.10` 与更早的 `v1.0.9`、`v1.0.8`、`v1.0.7`、`v1.0.6`、`v1.0.1`、`v1.0.1-pre.1`、`v1.0.0` 的安装版本检查更新都能收到 `v1.2.0`。`v1.0.1-pre.1`、`v1.0.11-pre.1` 作为历史预发布保留。旧 `v1.0.0-pre.1` 的更新检查仍指向上游，需要手动安装一次较新的包。
- **灵动岛节点名的来源与限制**：岛上显示的是出口 IP 探测（`probeOutboundIp`）返回的 `chains` 首项，也就是这次探测实际命中的出口节点名，不是另外读取代理页当前高亮的选项；规则模式下不同业务可能走不同节点，岛上展示的是当前出口探测命中的节点。节点名依赖探测成功返回，探测失败或尚未完成时小岛按「地区 → 速率」回退；直连时显示 `DIRECT`；节点名很长时系统可能截断小岛短文本。未在 Android 16 真机验证实际显示与截断效果。
- **「有新版本」药丸的位置与适用范围**：位于首页（仪表盘）顶部操作栏、**「编辑」按钮左侧**，与下载更新时显示进度百分比的 `LiveStatusButton` 在同一操作区（`statusActions`）。发现新版本且不处于下载 / 已就绪状态时显示带更新图标的「有新版本」胶囊；处于 `UpdateDownload`（下载中 / 已就绪）时药丸隐藏，同一位置由 `LiveStatusButton` 显示进度百分比或「更新已就绪」。编辑仪表盘时该操作区隐藏。不再放在配置卡片「自定义」来源标签旁，也不在「添加配置」菜单的「自定义」入口、主题页「自定义颜色」旁显示。药丸依赖一次成功的新版本检查（启动自动检查或手动检查）；从 1.0.9 起，点自动弹窗的「不再提示」只不再显示该版本的自动弹窗，自动检查继续、重启后检查到新版本仍会显示药丸；如果在设置中手动关闭「自动检查更新」，则重启后不会自动发现新版本，也不会出现药丸（手动检查发现后仍会出现）。应用重启后需要重新检查到新版本才会显示药丸（需要网络请求完成）；检查结果已是最新时隐藏。当前 Latest 是 1.2.0，装在 1.2.0 上不会出现药丸；1.2.2-pre.1 是 Pre-release，默认稳定通道不会收到，只有切到预发布通道才会看到。
- **液态玻璃默认档的适用范围**：1.0.6 起新安装和仍保存为 `standard` 的旧配置都会使用 `ultra` 极致档（升级步骤 10 一次性迁移）；显式选择了 `none` 或使用 HyperOS 皮肤的配置保持原样，不会被强制开启液态玻璃。
- **更新上岛的条件与限制**：需要 Android 16（API 36）及以上、系统允许通知且 `canPostPromotedNotifications()` 返回 true，同时「实时活动通知」开关为开；系统低于 16 或不允许提升时不会显示上岛通知，只在 APP 内与系统 DownloadManager 通知里显示进度。1.2.2 中通知由原生 `HostLink` 读取 host `app_update` 主题驱动，不依赖 Flutter 页面保持打开；下载进度仍由 Android 系统下载轮询（约 500 ms）后经 host 发布，APP 进程被杀后通知不再刷新；本 fork 没有为更新单独建立前台服务，也没有在 Android 16 真机验证实际超级岛 / 流体云展示。
- **自更新（Android 与 Windows 安装版）**：更新检查走 GitHub API。Android 下载和校验要求 Release 里的 APK 与 `.txt` 校验文件严格按 JiaHaoClash 命名；本机网络无法访问 `github.com` 下载 54 MB 附件，下载校验逻辑由 Widget 测试覆盖（包括校验通过、校验失败、文件缺失、权限弹窗、上岛状态等 150 余项），真机上的系统下载、安装权限弹窗和替换旧 Debug 包仍需在 Android 手机上实测。Windows 安装版要求 Release 同时提供 `JiaHaoClash-<version>-windows-amd64-setup.exe` 与包含其 SHA-256 的同一份校验文件；预发布通道的 API 与 Atom 回退都会同时检查校验文件和当前平台的安装包（Windows setup / Android APK），因此缺少对应安装包的 PC-only 预发布不会推给 Android。本机已验证更新逻辑能检测到 `v1.2.0` 并弹出更新提示（下载阶段受本机 `github.com` 连接重置影响），完整 58 MB 下载后的自动安装未在本机跑通；下载校验由测试和安装器静默更新模式实测分别覆盖。通过 `runas` 启动更新安装器时 Windows 可能弹出 UAC 确认；便携目录没有 `unins000.exe`，不参与自动更新，只打开 Release 页面。
- **Windows 版验证范围**：只在当前 Windows 11 x64（1600×900，NVIDIA GTX 1650）实机验证；未在 Windows 10 上实机测试，未做 macOS / Linux 构建。Windows 版没有导入真实订阅/节点，未验证实际代理转发、TUN、系统代理、托盘/热键与 Helper 服务全流程；安装程序未代码签名，SmartScreen 可能提示。安装程序、应用内更新与这两个平台的已知限制以本节为准。
- **1.2.2 测试版仍是 Debug 签名包**：`versionName` 是 `1.2.2`、构建标签是 `v1.2.2-pre.1`，APK 仍使用 `.dev` 包名和 Debug 证书（历史版本相同，证书 SHA-256 指纹 `b22a13a14074e54ce8bc64ae28668f9ad60c327fd8e4b928f8f735e3556825f6`），不能覆盖正式签名包，也不适合直接对外分发。
- **旧主题不会自动从上游红变蓝**：已在旧版里保存 `0xFFF44847` 的设备需要手动切皮肤或重置，原因见上表。
- **`cornerScale` / `cornerSmoothing` 尚未接入渲染**：目前只是 token 与测试值，不要把它当成已经生效的圆角调节。

## 许可证

GPL-3.0。本仓库以 [GPL-3.0](LICENSE) 分发，`LICENSE` 为原文未改动。

作为 GPL 衍生作品，再分发时必须：

1. 保留本 `LICENSE` 文件与上游版权声明；
2. 保留本 README 中指向 FlClash 项目的来源归属；
3. 以同一许可证公开全部修改后的源代码；
4. 分发二进制时随附对应源码或明确的源码获取方式。

[Concord](https://github.com/concord-net/concord) 是代理内核；[prism_ui](https://github.com/chen08209/prism_ui) 提供界面组件，各自遵循其原有许可证。FlClash、Concord、prism_ui 原作者对其原始作品保有的权利不受本修改版影响；相关名称与标识归各自项目或作者所有，本修改版与之无隶属或背书关系。原作者不对本 fork 或任何修改版负责。

**侵权处理**：本仓库是基于上游公开源码的衍生作品，仅作学习交流之用。若上游作者或任何权利人认为本仓库存在侵权（包括但不限于署名、许可标注、素材与商标使用），请通过 [提交 Issue](https://github.com/xiejiahao111227/JiaHaoClash/issues) 或 GitHub 用户 `@xiejiahao111227` 联系，说明具体条目即可；收到通知后会立即核实处理，需要时直接下架删除该仓库或相应内容。
