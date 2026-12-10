import 'package:material_ui/material_ui.dart';
import 'package:notice_board/app/theme/app_spacing.dart';
import 'package:notice_board/core/extensions/build_context_extensions.dart';
import 'package:notice_board/features/notices/domain/entities/notice_category.dart';

class NoticeCategoryIcon extends StatelessWidget {
  const NoticeCategoryIcon({
    required this.category,
    required this.isRead,
    super.key,
  });

  final NoticeCategory category;
  final bool isRead;

  @override
  Widget build(BuildContext context) {
    final noticeColors = context.noticeColors;
    final backgroundColor = noticeColors.categoryBackground(
      category,
      isRead: isRead,
    );
    final foregroundColor = noticeColors.categoryForeground(
      category,
      isRead: isRead,
    );

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(
          color: foregroundColor.withValues(alpha: isRead ? 0.10 : 0.16),
        ),
      ),
      alignment: Alignment.center,
      child: Icon(_iconForCategory(category), size: 21, color: foregroundColor),
    );
  }

  IconData _iconForCategory(NoticeCategory category) {
    return switch (category) {
      NoticeCategory.classes => Icons.videocam_rounded,
      NoticeCategory.exams => Icons.campaign_rounded,
      NoticeCategory.general => Icons.description_rounded,
    };
  }
}
