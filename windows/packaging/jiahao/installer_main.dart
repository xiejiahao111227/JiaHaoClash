import 'dart:async';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:fl_clash/ui/icons/icons.dart';
import 'package:flutter/foundation.dart' show TargetPlatform;
import 'package:flutter/widgets.dart';
import 'package:native/native.dart' show RustLib;
import 'package:native/window.dart'
    show TitleBarStyle, WindowListener, desktopWindow;
import 'package:path/path.dart' as p;
import 'package:prism_ui/prism_ui.dart';

const _appName = '嘉豪Clash';
const _appVersion = '1.0.10';
const _installerTitle = '$_appName 安装程序';
const _payloadMagic = 'JHCINNER';
const _payloadTrailerSize = 16;
const _installLogName = 'JiaHaoClash-installer.log';
const _success = Color(0xFF34C759);

Future<void> main(List<String> args) async {
  WidgetsFlutterBinding.ensureInitialized();
  if (_isSilent(args)) {
    exit(await _runSilent(args));
  }
  await RustLib.init();
  await desktopWindow.ensureInitialized();
  await desktopWindow.setPreventClose(true);
  await desktopWindow.setTitleBarStyle(TitleBarStyle.hidden);
  await desktopWindow.setRoundedCorners(true);
  const size = Size(1000, 680);
  await desktopWindow.setMinimumSize(size);
  try {
    final display = await desktopWindow.getPrimaryDisplay();
    if (display != null) {
      final area = display.workArea;
      await desktopWindow.setBounds(
        position: Offset(
          area.left + (area.width - size.width) / 2,
          area.top + (area.height - size.height) / 2,
        ),
        size: size,
      );
    } else {
      await desktopWindow.setSize(size);
    }
  } catch (_) {
    await desktopWindow.setSize(size);
  }
  runApp(const _InstallerApp());
  await desktopWindow.show();
  await desktopWindow.focus();
}

bool _isSilent(List<String> args) {
  for (final arg in args) {
    final lower = arg.toLowerCase();
    if (lower == '/silent' ||
        lower == '/verysilent' ||
        lower.startsWith('/updatefrom=') ||
        lower.startsWith('--updatefrom=')) {
      return true;
    }
  }
  return false;
}

void _writeLog(String message) {
  try {
    final file = File(p.join(Directory.systemTemp.path, _installLogName));
    file.writeAsStringSync(
      '[${DateTime.now().toIso8601String()}] $message\n',
      mode: FileMode.append,
      flush: true,
    );
  } catch (_) {}
}

Future<({String path, Directory directory})> _extractCore() async {
  final executable = File(Platform.resolvedExecutable);
  final raf = await executable.open(mode: FileMode.read);
  try {
    final length = await raf.length();
    if (length <= _payloadTrailerSize) {
      throw const FormatException('安装程序数据不完整');
    }
    await raf.setPosition(length - _payloadTrailerSize);
    final trailer = await raf.read(_payloadTrailerSize);
    final magic = String.fromCharCodes(trailer.sublist(8, _payloadTrailerSize));
    if (magic != _payloadMagic) {
      throw const FormatException('未找到安装核心，请重新下载完整的安装程序');
    }
    final lengthBytes = Uint8List.fromList(trailer.sublist(0, 8));
    final payloadLength = ByteData.sublistView(
      lengthBytes,
    ).getUint64(0, Endian.little);
    final payloadStart = length - _payloadTrailerSize - payloadLength;
    if (payloadStart < 0) {
      throw const FormatException('安装程序数据不完整');
    }
    final directory = Directory(
      p.join(Directory.systemTemp.path, 'JiaHaoClash-installer-${pid}'),
    );
    if (await directory.exists()) {
      await directory.delete(recursive: true);
    }
    await directory.create(recursive: true);
    final corePath = p.join(directory.path, 'JiaHaoClash-installer-core.exe');
    final sink = File(corePath).openWrite();
    await raf.setPosition(payloadStart);
    var remaining = payloadLength;
    while (remaining > 0) {
      final chunk = await raf.read(remaining > 1048576 ? 1048576 : remaining);
      if (chunk.isEmpty) {
        break;
      }
      sink.add(chunk);
      remaining -= chunk.length;
    }
    await sink.flush();
    await sink.close();
    if (remaining != 0) {
      throw const FormatException('安装程序数据不完整');
    }
    _writeLog('core extracted: $corePath ($payloadLength bytes)');
    return (path: corePath, directory: directory);
  } on FormatException {
    await raf.close();
    rethrow;
  } catch (error) {
    await raf.close();
    throw FormatException('解压安装核心失败：$error');
  }
}

Future<int> _runSilent(List<String> args) async {
  _writeLog('silent mode args: ${args.join(' ')}');
  ({String path, Directory directory})? core;
  try {
    core = await _extractCore();
    final skipped = <String>{
      '/silent',
      '/verysilent',
      '/suppressmsgboxes',
      '/norestart',
      '/sp-',
    };
    final forwarded = <String>[];
    for (final arg in args) {
      final lower = arg.toLowerCase();
      if (lower.startsWith('/log') || skipped.contains(lower)) {
        continue;
      }
      forwarded.add(arg);
    }
    final innerArgs = <String>[
      '/VERYSILENT',
      '/SUPPRESSMSGBOXES',
      '/NORESTART',
      '/SP-',
      '/LOG=${p.join(core.directory.path, 'install.log')}',
      ...forwarded,
    ];
    _writeLog('silent inner args: ${innerArgs.join(' ')}');
    final result = await Process.run(
      core.path,
      innerArgs,
      runInShell: false,
      stdoutEncoding: systemEncoding,
      stderrEncoding: systemEncoding,
    );
    _writeLog(
      'silent inner exit=${result.exitCode} stdout=${result.stdout} stderr=${result.stderr}',
    );
    try {
      final installLog = File(p.join(core.directory.path, 'install.log'));
      if (await installLog.exists()) {
        final tail = await installLog.readAsString();
        _writeLog(
          'inner log tail: ${tail.length > 4000 ? tail.substring(tail.length - 4000) : tail}',
        );
      }
    } catch (_) {}
    return result.exitCode;
  } catch (error) {
    _writeLog('silent mode failed: $error');
    return 1;
  } finally {
    if (core != null) {
      try {
        await core.directory.delete(recursive: true);
      } catch (_) {}
    }
  }
}

String _defaultInstallDir() {
  final local = Platform.environment['LOCALAPPDATA'];
  if (local != null && local.isNotEmpty) {
    return p.join(local, 'Programs', 'JiaHaoClash');
  }
  final profile = Platform.environment['USERPROFILE'] ?? '';
  return p.join(profile, 'AppData', 'Local', 'Programs', 'JiaHaoClash');
}

String _normalizeInstallDir(String raw) {
  var value = raw.trim();
  if (value.length >= 2 &&
      ((value.startsWith('"') && value.endsWith('"')) ||
          (value.startsWith("'") && value.endsWith("'")))) {
    value = value.substring(1, value.length - 1).trim();
  }
  while (value.length > 3 && (value.endsWith('\\') || value.endsWith('/'))) {
    value = value.substring(0, value.length - 1);
  }
  return value;
}

bool _isValidInstallDir(String value) {
  if (RegExp(r'^[A-Za-z]:[\\/]').firstMatch(value) == null) {
    return false;
  }
  final rest = value.substring(3).trim();
  return rest.isNotEmpty && value.length > 3;
}

ThemeData _buildTheme(Brightness brightness) {
  return ThemeData(
    colorScheme: seededColorScheme(
      seedColor: const Color(0xFF007AFF),
      brightness: brightness,
    ),
    fontFamilyFallback: appFontFamilyFallback(
      platform: TargetPlatform.windows,
      locales: const [Locale('zh', 'CN')],
    ),
  );
}

class _InstallerApp extends StatelessWidget {
  const _InstallerApp();

  @override
  Widget build(BuildContext context) {
    return PrismApp(
      debugShowCheckedModeBanner: false,
      title: _installerTitle,
      theme: _buildTheme(Brightness.light),
      darkTheme: _buildTheme(Brightness.dark),
      home: const _InstallerShell(),
    );
  }
}

enum _Stage { setup, installing, done, error }

class _InstallerShell extends StatefulWidget {
  const _InstallerShell();

  @override
  State<_InstallerShell> createState() => _InstallerShellState();
}

class _InstallerShellState extends State<_InstallerShell> with WindowListener {
  static const _installSteps = [
    '正在准备安装程序…',
    '正在写入程序文件…',
    '正在创建开始菜单和快捷方式…',
    '正在注册卸载信息…',
    '即将完成…',
  ];

  final _pathController = TextEditingController(text: _defaultInstallDir());
  _Stage _stage = _Stage.setup;
  Timer? _statusTimer;
  var _stepIndex = 0;
  var _desktopShortcut = true;
  var _launchAfterInstall = true;
  var _installedDir = '';
  String? _pathError;
  String? _error;

  bool get _busy => _stage == _Stage.installing;

  @override
  void initState() {
    super.initState();
    desktopWindow.addListener(this);
  }

  @override
  void dispose() {
    desktopWindow.removeListener(this);
    _statusTimer?.cancel();
    _pathController.dispose();
    super.dispose();
  }

  @override
  void onWindowClose() {
    if (!_busy) {
      unawaited(_closeWindow());
    }
  }

  Future<void> _closeWindow() async {
    if (_busy) {
      return;
    }
    await desktopWindow.setPreventClose(false);
    await desktopWindow.close();
  }

  Future<void> _startInstall() async {
    if (_busy) {
      return;
    }
    final dir = _normalizeInstallDir(_pathController.text);
    _pathController.text = dir;
    if (!_isValidInstallDir(dir)) {
      setState(() {
        _pathError = '请输入完整的安装路径，例如 D:\\Programs\\JiaHaoClash';
      });
      return;
    }
    setState(() {
      _stage = _Stage.installing;
      _pathError = null;
      _error = null;
      _stepIndex = 0;
    });
    _statusTimer?.cancel();
    _statusTimer = Timer.periodic(const Duration(milliseconds: 1500), (timer) {
      if (!mounted || _stage != _Stage.installing) {
        return;
      }
      if (_stepIndex < _installSteps.length - 1) {
        setState(() => _stepIndex++);
      }
    });
    ({String path, Directory directory})? core;
    try {
      core = await _extractCore();
      final logPath = p.join(core.directory.path, 'install.log');
      final args = <String>[
        '/VERYSILENT',
        '/SUPPRESSMSGBOXES',
        '/NORESTART',
        '/SP-',
        '/DIR=$dir',
        '/LOG=$logPath',
        if (_desktopShortcut) '/TASKS=desktopicon',
      ];
      _writeLog(
        'normal install dir="$dir" desktop=$_desktopShortcut args=${args.join(' ')}',
      );
      final result = await Process.run(core.path, args, runInShell: false);
      _writeLog('normal inner exit=${result.exitCode}');
      if (!mounted) {
        return;
      }
      final installed = File(p.join(dir, 'JiaHaoClash.exe')).existsSync();
      if (result.exitCode == 0 && installed) {
        _statusTimer?.cancel();
        setState(() {
          _installedDir = dir;
          _stage = _Stage.done;
          _launchAfterInstall = true;
        });
      } else {
        _statusTimer?.cancel();
        setState(() {
          _error = '安装程序返回错误代码 ${result.exitCode}。请确认安装位置可写，然后重试。';
          _stage = _Stage.error;
        });
      }
    } catch (error) {
      _writeLog('normal install failed: $error');
      if (mounted) {
        _statusTimer?.cancel();
        setState(() {
          _error = '$error';
          _stage = _Stage.error;
        });
      }
    } finally {
      _statusTimer?.cancel();
      if (core != null) {
        try {
          await core.directory.delete(recursive: true);
        } catch (_) {}
      }
    }
  }

  void _retry() {
    setState(() {
      _stage = _Stage.setup;
      _error = null;
      _stepIndex = 0;
    });
  }

  Future<void> _finish() async {
    if (_launchAfterInstall) {
      final exe = p.join(_installedDir, 'JiaHaoClash.exe');
      if (await File(exe).exists()) {
        await Process.start(
          exe,
          const [],
          workingDirectory: _installedDir,
          mode: ProcessStartMode.detached,
        );
      }
    }
    exit(0);
  }

  void _openInstallDir() {
    unawaited(
      Process.start('explorer.exe', [
        _installedDir,
      ], mode: ProcessStartMode.detached),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Surface(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Stack(
        children: [
          Positioned.fill(
            child: _Backdrop(dark: scheme.brightness == Brightness.dark),
          ),
          Column(
            children: [
              _TitleBar(
                busy: _busy,
                onMinimize: () => unawaited(desktopWindow.minimize()),
                onClose: () => unawaited(_closeWindow()),
              ),
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 260),
                  switchInCurve: Curves.easeOutCubic,
                  switchOutCurve: Curves.easeInCubic,
                  child: switch (_stage) {
                    _Stage.setup => _SetupView(
                      key: const ValueKey('setup'),
                      pathController: _pathController,
                      pathError: _pathError,
                      desktopShortcut: _desktopShortcut,
                      onDesktopShortcutChanged: (value) {
                        setState(() => _desktopShortcut = value);
                      },
                      onResetPath: () {
                        _pathController.text = _defaultInstallDir();
                        setState(() => _pathError = null);
                      },
                      onInstall: () => unawaited(_startInstall()),
                      onCancel: () => unawaited(_closeWindow()),
                    ),
                    _Stage.installing => _InstallingView(
                      key: const ValueKey('installing'),
                      status: _installSteps[_stepIndex],
                    ),
                    _Stage.done => _DoneView(
                      key: const ValueKey('done'),
                      directory: _installedDir,
                      launchAfterInstall: _launchAfterInstall,
                      onLaunchChanged: (value) {
                        setState(() => _launchAfterInstall = value);
                      },
                      onFinish: () => unawaited(_finish()),
                      onOpenDirectory: _openInstallDir,
                    ),
                    _Stage.error => _ErrorView(
                      key: const ValueKey('error'),
                      message: _error ?? '安装过程中出现未知错误。',
                      onRetry: _retry,
                      onClose: () => unawaited(_closeWindow()),
                    ),
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Backdrop extends StatelessWidget {
  const _Backdrop({required this.dark});

  final bool dark;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return IgnorePointer(
      child: Stack(
        children: [
          Positioned(
            top: -190,
            left: -110,
            child: _Glow(
              color: scheme.primary.withValues(alpha: dark ? 0.24 : 0.16),
              size: 520,
            ),
          ),
          Positioned(
            top: -90,
            right: 80,
            child: _Glow(
              color: const Color(
                0xFF8E7CFF,
              ).withValues(alpha: dark ? 0.14 : 0.10),
              size: 330,
            ),
          ),
          Positioned(
            bottom: -220,
            right: -80,
            child: _Glow(
              color: const Color(
                0xFFFF8A5B,
              ).withValues(alpha: dark ? 0.12 : 0.14),
              size: 460,
            ),
          ),
        ],
      ),
    );
  }
}

class _Glow extends StatelessWidget {
  const _Glow({required this.color, required this.size});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return ImageFiltered(
      imageFilter: ui.ImageFilter.blur(sigmaX: 90, sigmaY: 90),
      child: SizedBox.square(
        dimension: size,
        child: DecoratedBox(
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
      ),
    );
  }
}

class _TitleBar extends StatelessWidget {
  const _TitleBar({
    required this.busy,
    required this.onMinimize,
    required this.onClose,
  });

  final bool busy;
  final VoidCallback onMinimize;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onPanStart: busy ? null : (_) => unawaited(desktopWindow.startDragging()),
      child: SizedBox(
        height: 48,
        child: Padding(
          padding: const EdgeInsets.only(left: 20, right: 10),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(7),
                child: Image.asset(
                  'assets/images/icon.png',
                  width: 24,
                  height: 24,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                _installerTitle,
                style: AppTextStyle.callout.of(context, emphasized: true),
              ),
              const SizedBox(width: 8),
              _Tag(label: 'v$_appVersion'),
              const Spacer(),
              IconButton(
                onPressed: busy ? null : onMinimize,
                icon: const _MinimizeGlyph(),
                tooltip: '最小化',
                iconSize: 20,
                padding: EdgeInsets.zero,
              ),
              const SizedBox(width: 2),
              IconButton(
                onPressed: busy ? null : onClose,
                icon: const GlyphIcon(AppGlyphs.close, size: 17),
                tooltip: '关闭',
                iconSize: 20,
                padding: EdgeInsets.zero,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MinimizeGlyph extends StatelessWidget {
  const _MinimizeGlyph();

  @override
  Widget build(BuildContext context) {
    final color = IconTheme.of(context).color ?? const Color(0xFF808080);
    return SizedBox.square(
      dimension: 18,
      child: Center(
        child: DecoratedBox(
          decoration: ShapeDecoration(color: color, shape: AppShape.full),
          child: const SizedBox(width: 13, height: 1.8),
        ),
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return DecoratedBox(
      decoration: ShapeDecoration(
        color: scheme.primary.withValues(alpha: 0.12),
        shape: AppShape.full,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
        child: Text(
          label,
          style: AppTextStyle.caption2
              .of(context, emphasized: true)
              .copyWith(color: scheme.primary),
        ),
      ),
    );
  }
}

class _SetupView extends StatelessWidget {
  const _SetupView({
    super.key,
    required this.pathController,
    required this.pathError,
    required this.desktopShortcut,
    required this.onDesktopShortcutChanged,
    required this.onResetPath,
    required this.onInstall,
    required this.onCancel,
  });

  final TextEditingController pathController;
  final String? pathError;
  final bool desktopShortcut;
  final ValueChanged<bool> onDesktopShortcutChanged;
  final VoidCallback onResetPath;
  final VoidCallback onInstall;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(38, 8, 38, 28),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(width: 288, child: _HeroPanel()),
          const SizedBox(width: 38),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 10),
                Text(
                  '开始安装',
                  style: AppTextStyle.title1.of(context, emphasized: true),
                ),
                const SizedBox(height: 6),
                Text(
                  '几步即可完成安装，安装完成后即可导入配置使用。',
                  style: AppTextStyle.subheadline
                      .of(context)
                      .copyWith(color: scheme.onSurfaceVariant),
                ),
                const SizedBox(height: 22),
                _SectionCard(
                  title: '安装位置',
                  subtitle: '默认安装到当前用户目录，无需管理员权限。',
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      DecoratedBox(
                        decoration: ShapeDecoration(
                          color: scheme.surfaceContainerLowest.withValues(
                            alpha: 0.72,
                          ),
                          shape: AppShape.lg.copyWith(
                            side: BorderSide(
                              color: pathError == null
                                  ? scheme.outlineVariant.withValues(
                                      alpha: 0.65,
                                    )
                                  : scheme.error,
                            ),
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 14,
                          ),
                          child: TextField(
                            controller: pathController,
                            style: AppTextStyle.callout.of(context),
                            decoration: const InputDecoration.collapsed(
                              hintText: '输入安装路径',
                            ),
                            onSubmitted: (_) => onInstall(),
                          ),
                        ),
                      ),
                      if (pathError != null) ...[
                        const SizedBox(height: 8),
                        Text(
                          pathError!,
                          style: AppTextStyle.footnote
                              .of(context)
                              .copyWith(color: scheme.error),
                        ),
                      ],
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              '可输入任意可写文件夹路径。',
                              style: AppTextStyle.caption1
                                  .of(context)
                                  .copyWith(color: scheme.onSurfaceVariant),
                            ),
                          ),
                          TextButton(
                            onPressed: onResetPath,
                            child: const Text('恢复默认路径'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                _SectionCard(
                  title: '安装选项',
                  subtitle: '开始菜单快捷方式会自动创建。',
                  child: _CheckRow(
                    value: desktopShortcut,
                    onChanged: onDesktopShortcutChanged,
                    title: '创建桌面快捷方式',
                    subtitle: '在桌面放一个嘉豪Clash 图标，方便快速启动。',
                  ),
                ),
                const Spacer(),
                Text(
                  '安装即表示你已阅读并同意嘉豪Clash 的免责声明；安装过程不会收集你的个人数据。',
                  style: AppTextStyle.footnote
                      .of(context)
                      .copyWith(color: scheme.onSurfaceVariant, height: 1.45),
                ),
                const SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    OutlinedButton(
                      onPressed: onCancel,
                      child: const Text('取消'),
                    ),
                    const SizedBox(width: 12),
                    FilledButton.icon(
                      onPressed: onInstall,
                      icon: const GlyphIcon(AppGlyphs.cloudDownload, size: 20),
                      label: const Text('开始安装'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroPanel extends StatelessWidget {
  const _HeroPanel();

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 26),
        const _AppIcon(size: 128, radius: 32),
        const SizedBox(height: 26),
        Text(
          _appName,
          style: AppTextStyle.largeTitle.of(context, emphasized: true),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: const [
            _Pill(label: 'Windows 桌面版'),
            _Tag(label: 'v$_appVersion'),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          '与安卓版同源的 Prism 界面，简单、流畅、可定制。',
          style: AppTextStyle.callout
              .of(context)
              .copyWith(color: scheme.onSurfaceVariant, height: 1.55),
        ),
        const SizedBox(height: 14),
        Text(
          '支持导入订阅与配置、系统代理、规则分流、实时请求与流量统计。',
          style: AppTextStyle.footnote
              .of(context)
              .copyWith(color: scheme.onSurfaceVariant, height: 1.55),
        ),
        const Spacer(),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: const [
            _FeaturePill(glyph: AppGlyphs.verified, label: 'Concord 内核'),
            _FeaturePill(glyph: AppGlyphs.profiles, label: '订阅配置'),
            _FeaturePill(glyph: AppGlyphs.computer, label: '系统代理'),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          '基于 FlClash · prism_ui',
          style: AppTextStyle.caption2
              .of(context)
              .copyWith(color: scheme.onSurfaceVariant.withValues(alpha: 0.7)),
        ),
      ],
    );
  }
}

class _FeaturePill extends StatelessWidget {
  const _FeaturePill({required this.glyph, required this.label});

  final Glyph glyph;
  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return DecoratedBox(
      decoration: ShapeDecoration(
        color: scheme.surfaceContainer.withValues(alpha: 0.55),
        shape: AppShape.full.copyWith(
          side: BorderSide(
            color: scheme.outlineVariant.withValues(alpha: 0.45),
          ),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            GlyphIcon(glyph, size: 15, color: scheme.primary),
            const SizedBox(width: 6),
            Text(
              label,
              style: AppTextStyle.caption1
                  .of(context, emphasized: true)
                  .copyWith(color: scheme.onSurface),
            ),
          ],
        ),
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return DecoratedBox(
      decoration: ShapeDecoration(
        color: scheme.primary.withValues(alpha: 0.14),
        shape: AppShape.full,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        child: Text(
          label,
          style: AppTextStyle.caption1
              .of(context, emphasized: true)
              .copyWith(color: scheme.primary),
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.title,
    required this.subtitle,
    required this.child,
  });

  final String title;
  final String subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Surface(
      color: context.raisedSurfaceLevel.colorOf(scheme),
      shape: AppShape.xl,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              title,
              style: AppTextStyle.headline.of(context, emphasized: true),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: AppTextStyle.footnote
                  .of(context)
                  .copyWith(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }
}

class _CheckRow extends StatelessWidget {
  const _CheckRow({
    required this.value,
    required this.onChanged,
    required this.title,
    required this.subtitle,
  });

  final bool value;
  final ValueChanged<bool> onChanged;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => onChanged(!value),
      child: Row(
        children: [
          Checkbox(value: value, onChanged: (next) => onChanged(next ?? false)),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyle.callout.of(context, emphasized: true),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: AppTextStyle.footnote
                      .of(context)
                      .copyWith(color: scheme.onSurfaceVariant),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AppIcon extends StatelessWidget {
  const _AppIcon({required this.size, required this.radius});

  final double size;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final dark = scheme.brightness == Brightness.dark;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            color: scheme.primary.withValues(alpha: dark ? 0.28 : 0.22),
            blurRadius: 36,
            spreadRadius: 2,
            offset: const Offset(0, 14),
          ),
          BoxShadow(
            color: const Color(
              0xFF000000,
            ).withValues(alpha: dark ? 0.35 : 0.12),
            blurRadius: 22,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Image.asset('assets/images/icon.png', fit: BoxFit.cover),
      ),
    );
  }
}

class _InstallingView extends StatelessWidget {
  const _InstallingView({super.key, required this.status});

  final String status;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 580),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const _AppIcon(size: 96, radius: 24),
            const SizedBox(height: 24),
            Text(
              '正在安装$_appName',
              style: AppTextStyle.title1.of(context, emphasized: true),
            ),
            const SizedBox(height: 8),
            Text(
              '请稍候，不要关闭安装程序。',
              style: AppTextStyle.subheadline
                  .of(context)
                  .copyWith(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: 26),
            Surface(
              color: context.raisedSurfaceLevel.colorOf(scheme),
              shape: AppShape.xl,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 22, 24, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        GlyphIcon(
                          AppGlyphs.cloudDownload,
                          size: 22,
                          color: scheme.primary,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            status,
                            style: AppTextStyle.headline.of(
                              context,
                              emphasized: true,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    const LinearProgressIndicator(value: null),
                    const SizedBox(height: 14),
                    Text(
                      '正在为当前用户安装，不需要管理员权限。安装完成后会自动进入下一步。',
                      style: AppTextStyle.footnote
                          .of(context)
                          .copyWith(
                            color: scheme.onSurfaceVariant,
                            height: 1.45,
                          ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DoneView extends StatelessWidget {
  const _DoneView({
    super.key,
    required this.directory,
    required this.launchAfterInstall,
    required this.onLaunchChanged,
    required this.onFinish,
    required this.onOpenDirectory,
  });

  final String directory;
  final bool launchAfterInstall;
  final ValueChanged<bool> onLaunchChanged;
  final VoidCallback onFinish;
  final VoidCallback onOpenDirectory;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 620),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DecoratedBox(
              decoration: const ShapeDecoration(
                color: _success,
                shape: AppShape.circle,
              ),
              child: const SizedBox.square(
                dimension: 86,
                child: Center(
                  child: GlyphIcon(
                    AppGlyphs.check,
                    size: 44,
                    color: Color(0xFFFFFFFF),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              '安装完成',
              style: AppTextStyle.title1.of(context, emphasized: true),
            ),
            const SizedBox(height: 8),
            Text(
              '$_appName $_appVersion 已成功安装到你的电脑。',
              style: AppTextStyle.subheadline
                  .of(context)
                  .copyWith(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: 24),
            Surface(
              color: context.raisedSurfaceLevel.colorOf(scheme),
              shape: AppShape.xl,
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Row(
                  children: [
                    GlyphIcon(
                      AppGlyphs.computer,
                      size: 22,
                      color: scheme.primary,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '安装位置',
                            style: AppTextStyle.caption1
                                .of(context)
                                .copyWith(color: scheme.onSurfaceVariant),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            directory,
                            style: AppTextStyle.callout.of(
                              context,
                              emphasized: true,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            _CheckRow(
              value: launchAfterInstall,
              onChanged: onLaunchChanged,
              title: '启动$_appName',
              subtitle: '点击「完成」后自动打开应用。',
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                OutlinedButton(
                  onPressed: onOpenDirectory,
                  child: const Text('打开安装位置'),
                ),
                const SizedBox(width: 12),
                FilledButton(onPressed: onFinish, child: const Text('完成')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({
    super.key,
    required this.message,
    required this.onRetry,
    required this.onClose,
  });

  final String message;
  final VoidCallback onRetry;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DecoratedBox(
              decoration: ShapeDecoration(
                color: scheme.errorContainer,
                shape: AppShape.circle,
              ),
              child: SizedBox.square(
                dimension: 82,
                child: Center(
                  child: GlyphIcon(
                    AppGlyphs.warning,
                    size: 38,
                    color: scheme.onErrorContainer,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 22),
            Text(
              '安装失败',
              style: AppTextStyle.title1.of(context, emphasized: true),
            ),
            const SizedBox(height: 10),
            Text(
              message,
              textAlign: TextAlign.center,
              style: AppTextStyle.callout
                  .of(context)
                  .copyWith(color: scheme.onSurfaceVariant, height: 1.5),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                OutlinedButton(onPressed: onClose, child: const Text('关闭')),
                const SizedBox(width: 12),
                FilledButton(onPressed: onRetry, child: const Text('重试')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
