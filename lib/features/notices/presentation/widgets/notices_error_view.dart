import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_board/app/theme/app_spacing.dart';
import 'package:notice_board/core/errors/failure_localization.dart';
import 'package:notice_board/core/errors/failures.dart';
import 'package:notice_board/core/extensions/build_context_extensions.dart';

class NoticesErrorView extends StatelessWidget {
  const NoticesErrorView({required this.onRetry, super.key, this.failure});

  final VoidCallback onRetry;
  final Failure? failure;

  @override
  Widget build(BuildContext context) {
    final noticeColors = context.noticeColors;
    final effectiveFailure = failure ?? const Failure.network();

    return Center(
      key: const ValueKey<String>('notices_error_view'),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                color: noticeColors.errorIllustrationHalo,
                shape: BoxShape.circle,
                border: Border.all(
                  color: context.colorScheme.error.withValues(alpha: 0.12),
                ),
              ),
              alignment: Alignment.center,
              child: Container(
                width: 68,
                height: 68,
                decoration: BoxDecoration(
                  color: noticeColors.errorIllustrationBackground,
                  shape: BoxShape.circle,
                  boxShadow: noticeColors.cardShadows(
                    isUnread: false,
                    isExpanded: false,
                  ),
                ),
                alignment: Alignment.center,
                child: Icon(
                  Icons.warning_amber_rounded,
                  size: 32,
                  color: context.colorScheme.error,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            Text(
              context.tr(effectiveFailure.loadErrorTitleKey),
              style: context.textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.sm),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 300),
              child: Text(
                context.tr(effectiveFailure.loadErrorSubtitleKey),
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                boxShadow: noticeColors.pillShadows(isSelected: true),
              ),
              child: FilledButton(
                key: const ValueKey<String>('error_retry_button'),
                onPressed: onRetry,
                style: FilledButton.styleFrom(
                  minimumSize: const Size(148, AppSpacing.minTouchTarget),
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.xl,
                    vertical: AppSpacing.md,
                  ),
                  shape: const StadiumBorder(),
                ),
                child: Text(
                  context.tr('common.retry'),
                  style: context.textTheme.labelLarge?.copyWith(
                    color: context.colorScheme.onPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
