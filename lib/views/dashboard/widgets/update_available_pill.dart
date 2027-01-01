import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/host/app_update.dart';
import 'package:fl_clash/providers/providers.dart';
import 'package:fl_clash/ui/icons/icons.dart';
import 'package:fl_clash/views/dashboard/widgets/live_status.dart';
import 'package:fl_clash/views/dashboard/widgets/live_status_builtin.dart';
import 'package:fl_clash/views/dashboard/widgets/status_badge.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:prism_ui/prism_ui.dart';

class UpdateAvailablePill extends ConsumerWidget {
  const UpdateAvailablePill({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final available = ref.watch(appUpdateReleaseProvider) != null;
    final downloading = ref.watch(
      appUpdateStateProvider.select(
        (state) =>
            state is AppUpdateStateDownloading || state is AppUpdateStateReady,
      ),
    );
    if (!available || downloading) {
      return const SizedBox.shrink();
    }
    return _UpdateAvailablePillButton(
      onPressed: () => openAvailableUpdate(context, ref),
    );
  }
}

class _UpdateAvailablePillButton extends StatelessWidget {
  const _UpdateAvailablePillButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final label = context.appLocalizations.newVersionAvailable;
    final glyphSize = TonalButtonSize.section.icon;
    return Semantics(
      button: true,
      label: label,
      onTap: onPressed,
      excludeSemantics: true,
      child: Tooltip(
        message: label,
        child: FilledButton(
          onPressed: onPressed,
          style: statusBadgeStyle(
            context,
            background: colorScheme.primary,
            foreground: colorScheme.onPrimary,
            glyphSize: glyphSize,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: TonalButtonTheme.filledHorizontalPadding,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 6,
              children: [
                SizedBox.square(
                  dimension: glyphSize,
                  child: const GlyphIcon(AppGlyphs.autoCheckUpdate),
                ),
                Text(
                  label,
                  maxLines: 1,
                  style: AppTextStyle.footnote
                      .of(context, emphasized: true)
                      .copyWith(color: colorScheme.onPrimary),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Future<void> openAvailableUpdate(BuildContext context, WidgetRef ref) async {
  final outcome = await ref
      .read(updateActionProvider.notifier)
      .openAvailableUpdate();
  if (outcome == UpdateCheckOutcome.downloading && context.mounted) {
    showLiveStatus(context, watchUpdateStatuses);
  }
}
