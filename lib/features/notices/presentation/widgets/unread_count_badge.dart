import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_board/app/theme/app_spacing.dart';
import 'package:notice_board/core/extensions/build_context_extensions.dart';
import 'package:notice_board/core/utils/notice_time_formatter.dart';

class UnreadCountBadge extends StatelessWidget {
  const UnreadCountBadge({required this.count, super.key});

  final int count;

  @override
  Widget build(BuildContext context) {
    final languageCode = context.locale.languageCode;
    final formattedCount = NoticeTimeFormatter.formatNumber(
      count,
      languageCode: languageCode,
    );

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 200),
      transitionBuilder: (child, animation) {
        return ScaleTransition(
          scale: animation,
          child: FadeTransition(opacity: animation, child: child),
        );
      },
      child: count <= 0
          ? const SizedBox.shrink(key: ValueKey<String>('unread_badge_empty'))
          : Semantics(
              key: ValueKey<int>(count),
              label: context.tr(
                'notices.unread_count_semantics',
                args: <String>[formattedCount],
              ),
              child: Container(
                constraints: const BoxConstraints(minWidth: 24, minHeight: 24),
                height: 24,
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
                decoration: BoxDecoration(
                  color: context.colorScheme.primary,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                  boxShadow: <BoxShadow>[
                    BoxShadow(
                      color: context.noticeColors.activePillShadow,
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: Text(
                  formattedCount,
                  textAlign: TextAlign.center,
                  strutStyle: const StrutStyle(
                    fontSize: 12,
                    height: 1,
                    forceStrutHeight: true,
                  ),
                  style: context.textTheme.labelSmall?.copyWith(
                    color: context.colorScheme.onPrimary,
                    fontSize: 12,
                    height: 1,
                  ),
                ),
              ),
            ),
    );
  }
}
