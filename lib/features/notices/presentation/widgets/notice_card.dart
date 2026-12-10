import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_board/app/theme/app_spacing.dart';
import 'package:notice_board/core/extensions/build_context_extensions.dart';
import 'package:notice_board/core/utils/notice_time_formatter.dart';
import 'package:notice_board/features/notices/domain/entities/notice.dart';
import 'package:notice_board/features/notices/presentation/widgets/notice_category_icon.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    required this.notice,
    required this.isExpanded,
    required this.onTap,
    super.key,
  });

  final Notice notice;
  final bool isExpanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final languageCode = context.locale.languageCode;
    final noticeColors = context.noticeColors;
    final isUnread = !notice.isRead;

    final title = notice.localizedTitle(languageCode);
    final body = notice.localizedBody(languageCode);
    final categoryLabel = context.tr(notice.category.translationKey);
    final formattedTime = NoticeTimeFormatter.formatPublishedTime(
      notice.publishedAt,
      languageCode: languageCode,
      amLabel: context.tr('notices.time.am'),
      pmLabel: context.tr('notices.time.pm'),
    );

    final semanticsHint = isUnread
        ? context.tr('notices.semantics.unread_card_hint')
        : isExpanded
        ? context.tr('notices.semantics.read_card_collapse_hint')
        : context.tr('notices.semantics.read_card_expand_hint');

    const outerRadiusValue = AppSpacing.radiusLg;
    const borderWidth = 1.0;
    final outerBorderRadius = BorderRadius.circular(outerRadiusValue);
    // Concentric inner radius ensures ripple and children never bleed into the border.
    final innerBorderRadius = BorderRadius.circular(
      outerRadiusValue - borderWidth,
    );

    final borderColor = isExpanded
        ? noticeColors.expandedCardBorder
        : isUnread
        ? noticeColors.unreadCardBorder
        : noticeColors.readCardBorder;

    return Semantics(
      container: true,
      button: true,
      expanded: isExpanded,
      hint: semanticsHint,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        decoration: BoxDecoration(
          color: isUnread
              ? noticeColors.unreadCardBackground
              : noticeColors.readCardBackground,
          borderRadius: outerBorderRadius,
          border: Border.all(color: borderColor, width: borderWidth),
          boxShadow: noticeColors.cardShadows(
            isUnread: isUnread,
            isExpanded: isExpanded,
          ),
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: innerBorderRadius,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            key: ValueKey<String>('notice_card_tap_${notice.id}'),
            borderRadius: innerBorderRadius,
            onTap: onTap,
            child: Stack(
              children: <Widget>[
                // Inset vertical capsule sits purely on the straight left edge
                // (starting after the 16px corner arc) so it never clips into corners.
                Positioned(
                  left: 0,
                  top: AppSpacing.lg + 2,
                  bottom: AppSpacing.lg + 2,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeOutCubic,
                    width: isUnread ? 3.5 : 0,
                    decoration: BoxDecoration(
                      color: noticeColors.unreadAccentBar,
                      borderRadius: const BorderRadius.horizontal(
                        right: Radius.circular(AppSpacing.radiusXs),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          NoticeCategoryIcon(
                            category: notice.category,
                            isRead: notice.isRead,
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  title,
                                  style: context.textTheme.titleMedium
                                      ?.copyWith(
                                        color: isUnread
                                            ? noticeColors.unreadTitleText
                                            : noticeColors.readTitleText,
                                        fontWeight: isUnread
                                            ? FontWeight.w700
                                            : FontWeight.w500,
                                      ),
                                ),
                                const SizedBox(height: AppSpacing.xs),
                                Text(
                                  '$formattedTime · $categoryLabel',
                                  style: context.textTheme.bodySmall?.copyWith(
                                    color: noticeColors.metadataText,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Padding(
                            padding: const EdgeInsets.only(top: AppSpacing.xxs),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                if (isUnread) ...<Widget>[
                                  _NewNoticeBadge(
                                    key: ValueKey<String>(
                                      'new_badge_${notice.id}',
                                    ),
                                  ),
                                  const SizedBox(width: AppSpacing.xs + 2),
                                ],
                                AnimatedContainer(
                                  duration: const Duration(milliseconds: 220),
                                  curve: Curves.easeOutCubic,
                                  width: 28,
                                  height: 28,
                                  decoration: BoxDecoration(
                                    color: isExpanded
                                        ? context.colorScheme.primary
                                              .withValues(alpha: 0.10)
                                        : Colors.transparent,
                                    shape: BoxShape.circle,
                                  ),
                                  alignment: Alignment.center,
                                  child: AnimatedRotation(
                                    turns: isExpanded ? 0.5 : 0.0,
                                    duration: const Duration(milliseconds: 220),
                                    curve: Curves.easeOutCubic,
                                    child: Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      size: 20,
                                      color: isExpanded
                                          ? context.colorScheme.primary
                                          : noticeColors.metadataText,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      AnimatedSize(
                        duration: const Duration(milliseconds: 240),
                        curve: Curves.easeOutCubic,
                        alignment: Alignment.topCenter,
                        child: isExpanded
                            ? Padding(
                                padding: const EdgeInsets.only(
                                  top: AppSpacing.md + 2,
                                ),
                                child: Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(
                                    AppSpacing.md + 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: noticeColors.expandedBodyBackground,
                                    borderRadius: BorderRadius.circular(
                                      AppSpacing.radiusMd,
                                    ),
                                    border: Border.all(
                                      color: noticeColors.readCardBorder,
                                    ),
                                  ),
                                  child: Text(
                                    body,
                                    key: ValueKey<String>(
                                      'notice_body_${notice.id}',
                                    ),
                                    style: context.textTheme.bodyMedium
                                        ?.copyWith(
                                          color: noticeColors.bodyText,
                                        ),
                                  ),
                                ),
                              )
                            : const SizedBox(width: double.infinity),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NewNoticeBadge extends StatelessWidget {
  const _NewNoticeBadge({super.key});

  @override
  Widget build(BuildContext context) {
    final noticeColors = context.noticeColors;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm + 1,
        vertical: AppSpacing.xxs + 1,
      ),
      decoration: BoxDecoration(
        color: noticeColors.newBadgeBackground,
        borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
        border: Border.all(color: noticeColors.newBadgeBorder),
      ),
      child: Text(
        context.tr('notices.new_badge'),
        style: context.textTheme.labelSmall?.copyWith(
          color: noticeColors.newBadgeForeground,
        ),
      ),
    );
  }
}
