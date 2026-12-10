import 'package:material_ui/material_ui.dart';
import 'package:notice_board/app/theme/app_spacing.dart';
import 'package:notice_board/core/extensions/build_context_extensions.dart';

class NoticeSkeletonList extends StatefulWidget {
  const NoticeSkeletonList({super.key, this.itemCount = 6});

  final int itemCount;

  @override
  State<NoticeSkeletonList> createState() => _NoticeSkeletonListState();
}

class _NoticeSkeletonListState extends State<NoticeSkeletonList>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 950),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final noticeColors = context.noticeColors;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final barColor = Color.lerp(
          noticeColors.skeletonBase,
          noticeColors.skeletonHighlight,
          Curves.easeInOut.transform(_controller.value),
        )!;

        return ListView(
          key: const ValueKey<String>('notice_skeleton_list'),
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.md + 6,
            AppSpacing.lg,
            AppSpacing.xl,
          ),
          children: <Widget>[
            Row(
              children: <Widget>[
                _SkeletonBox(
                  width: 68,
                  height: AppSpacing.controlHeight,
                  radius: AppSpacing.radiusPill,
                  color: barColor,
                ),
                const SizedBox(width: AppSpacing.sm),
                _SkeletonBox(
                  width: 88,
                  height: AppSpacing.controlHeight,
                  radius: AppSpacing.radiusPill,
                  color: barColor,
                ),
                const Spacer(),
                _SkeletonBox(
                  width: 58,
                  height: AppSpacing.controlHeight,
                  radius: AppSpacing.radiusPill,
                  color: barColor,
                ),
                const SizedBox(width: AppSpacing.sm),
                _SkeletonBox(
                  width: AppSpacing.controlHeight,
                  height: AppSpacing.controlHeight,
                  radius: AppSpacing.radiusPill,
                  color: barColor,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md + 4),
            for (var index = 0; index < widget.itemCount; index++) ...<Widget>[
              _SkeletonNoticeCard(barColor: barColor),
              if (index < widget.itemCount - 1)
                const SizedBox(height: AppSpacing.md),
            ],
          ],
        );
      },
    );
  }
}

class _SkeletonNoticeCard extends StatelessWidget {
  const _SkeletonNoticeCard({required this.barColor});

  final Color barColor;

  @override
  Widget build(BuildContext context) {
    final noticeColors = context.noticeColors;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: noticeColors.unreadCardBackground,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: noticeColors.readCardBorder),
        boxShadow: noticeColors.cardShadows(isUnread: false, isExpanded: false),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          _SkeletonBox(
            width: 44,
            height: 44,
            radius: AppSpacing.radiusMd,
            color: barColor,
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const SizedBox(height: AppSpacing.xxs),
                _SkeletonBox(
                  width: double.infinity,
                  height: 15,
                  radius: AppSpacing.radiusXs,
                  color: barColor,
                ),
                const SizedBox(height: AppSpacing.sm + 2),
                _SkeletonBox(
                  width: 128,
                  height: 11,
                  radius: AppSpacing.radiusXs,
                  color: barColor,
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          _SkeletonBox(
            width: 44,
            height: 20,
            radius: AppSpacing.radiusPill,
            color: barColor,
          ),
        ],
      ),
    );
  }
}

class _SkeletonBox extends StatelessWidget {
  const _SkeletonBox({
    required this.width,
    required this.height,
    required this.radius,
    required this.color,
  });

  final double width;
  final double height;
  final double radius;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
