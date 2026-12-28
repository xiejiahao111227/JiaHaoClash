import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/providers/providers.dart';
import 'package:fl_clash/state.dart';
import 'package:fl_clash/views/dashboard/widgets/live_status.dart';
import 'package:fl_clash/views/dashboard/widgets/live_status_builtin.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:prism_ui/prism_ui.dart';

const updatePillLabelSpacing = 6.0;
const _pillHorizontalPadding = 8.0;
const _minLabelWidth = 24.0;

double updateAvailablePillWidth(BuildContext context) {
  final style = AppTextStyle.caption1.of(context, emphasized: true);
  return globalState.measure
          .computeTextSize(
            Text(context.appLocalizations.newVersionAvailable, style: style),
          )
          .width +
      _pillHorizontalPadding * 2;
}

class UpdateAwareSourceLabel extends ConsumerWidget {
  const UpdateAwareSourceLabel({
    super.key,
    required this.text,
    required this.style,
  });

  final String text;
  final TextStyle style;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasUpdate = ref.watch(appUpdateReleaseProvider) != null;
    if (!hasUpdate) {
      return Text(text, maxLines: 1, style: style);
    }
    return LayoutBuilder(
      builder: (context, constraints) {
        final label = Text(
          text,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: style,
        );
        if (!constraints.hasBoundedWidth) {
          return Row(
            mainAxisSize: MainAxisSize.min,
            spacing: updatePillLabelSpacing,
            children: [label, const UpdateAvailablePill()],
          );
        }
        final pillWidth = updateAvailablePillWidth(context);
        final labelFits =
            globalState.measure.computeTextSize(label).width +
                updatePillLabelSpacing +
                pillWidth <=
            constraints.maxWidth;
        final someLabelFits =
            _minLabelWidth + updatePillLabelSpacing + pillWidth <=
            constraints.maxWidth;
        if (!labelFits && !someLabelFits) {
          return const Row(
            mainAxisSize: MainAxisSize.min,
            children: [Flexible(child: UpdateAvailablePill())],
          );
        }
        return Row(
          mainAxisSize: MainAxisSize.min,
          spacing: updatePillLabelSpacing,
          children: [
            Flexible(child: label),
            const UpdateAvailablePill(),
          ],
        );
      },
    );
  }
}

class UpdateAvailablePill extends ConsumerWidget {
  const UpdateAvailablePill({super.key, this.onPressed});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = context.colorScheme;
    return PressRegion(
      onTap: onPressed ?? () => openAvailableUpdate(context, ref),
      shape: AppShape.full,
      child: DecoratedBox(
        decoration: ShapeDecoration(
          color: colorScheme.primary,
          shape: AppShape.full,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          child: Text(
            context.appLocalizations.newVersionAvailable,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyle.caption1
                .of(context, emphasized: true)
                .copyWith(color: colorScheme.onPrimary),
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
