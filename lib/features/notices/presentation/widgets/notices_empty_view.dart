import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_board/app/theme/app_spacing.dart';
import 'package:notice_board/core/extensions/build_context_extensions.dart';

enum NoticesEmptyVariant { noNotices, allCaughtUp }

class NoticesEmptyView extends StatelessWidget {
  const NoticesEmptyView({required this.variant, super.key});

  final NoticesEmptyVariant variant;

  @override
  Widget build(BuildContext context) {
    final noticeColors = context.noticeColors;
    final isNoNotices = variant == NoticesEmptyVariant.noNotices;
    final titleKey = isNoNotices
        ? 'notices.empty.no_notices_title'
        : 'notices.empty.all_caught_up_title';
    final subtitleKey = isNoNotices
        ? 'notices.empty.no_notices_subtitle'
        : 'notices.empty.all_caught_up_subtitle';
    final iconData = isNoNotices
        ? Icons.campaign_outlined
        : Icons.task_alt_rounded;

    return CustomScrollView(
      key: ValueKey<String>('notices_empty_${variant.name}'),
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: <Widget>[
        SliverFillRemaining(
          hasScrollBody: false,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.xxl),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    color: noticeColors.emptyIllustrationHalo,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: context.colorScheme.primary.withValues(
                        alpha: 0.10,
                      ),
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Container(
                    width: 68,
                    height: 68,
                    decoration: BoxDecoration(
                      color: noticeColors.emptyIllustrationBackground,
                      shape: BoxShape.circle,
                      boxShadow: noticeColors.cardShadows(
                        isUnread: false,
                        isExpanded: false,
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Icon(
                      iconData,
                      size: 32,
                      color: context.colorScheme.primary,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                Text(
                  context.tr(titleKey),
                  style: context.textTheme.titleLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.sm),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 300),
                  child: Text(
                    context.tr(subtitleKey),
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
