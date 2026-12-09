import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_board/app/theme/app_spacing.dart';
import 'package:notice_board/core/extensions/build_context_extensions.dart';
import 'package:notice_board/core/utils/debug_failure_simulator.dart';
import 'package:notice_board/core/widgets/responsive_center.dart';
import 'package:notice_board/features/notices/presentation/providers/notice_action_feedback.dart';
import 'package:notice_board/features/notices/presentation/providers/notices_controller.dart';
import 'package:notice_board/features/notices/presentation/providers/notices_selectors.dart';
import 'package:notice_board/features/notices/presentation/providers/notices_state.dart';
import 'package:notice_board/features/notices/presentation/widgets/notice_card.dart';
import 'package:notice_board/features/notices/presentation/widgets/notice_filter_bar.dart';
import 'package:notice_board/features/notices/presentation/widgets/notice_skeleton_list.dart';
import 'package:notice_board/features/notices/presentation/widgets/notices_empty_view.dart';
import 'package:notice_board/features/notices/presentation/widgets/notices_error_view.dart';
import 'package:notice_board/features/notices/presentation/widgets/preferences_and_debug_sheet.dart';
import 'package:notice_board/features/notices/presentation/widgets/unread_count_badge.dart';

class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<NoticeActionFeedback?>(
      noticesControllerProvider.select((state) => state.feedback),
      (previous, next) {
        if (next == null) {
          return;
        }
        _showRollbackSnackBar(context, ref, next);
      },
    );

    final status = ref.watch(
      noticesControllerProvider.select((state) => state.status),
    );
    final loadFailure = ref.watch(
      noticesControllerProvider.select((state) => state.loadFailure),
    );
    final unreadCount = ref.watch(unreadNoticesCountProvider);
    final canMarkAll = ref.watch(canMarkAllReadProvider);
    final notifier = ref.read(noticesControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        titleSpacing: AppSpacing.lg,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Flexible(
              child: Text(
                context.tr('notices.title'),
                overflow: TextOverflow.ellipsis,
                style: context.textTheme.headlineSmall,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            UnreadCountBadge(count: unreadCount),
          ],
        ),
        actions: <Widget>[
          TextButton(
            key: const ValueKey<String>('mark_all_read_button'),
            style: TextButton.styleFrom(
              minimumSize: const Size(64, AppSpacing.minTouchTarget),
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            ),
            onPressed: canMarkAll
                ? () => unawaited(notifier.markAllAsRead())
                : null,
            child: Text(
              context.tr('notices.mark_all_read'),
              style: context.textTheme.labelLarge?.copyWith(
                color: canMarkAll
                    ? context.colorScheme.primary
                    : context.colorScheme.onSurfaceVariant.withValues(
                        alpha: 0.45,
                      ),
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const _PreferencesActionButton(),
          const SizedBox(width: AppSpacing.xs),
        ],
      ),
      body: SafeArea(
        top: false,
        child: ResponsiveCenter(
          child: switch (status) {
            NoticesStatus.initialLoading => const NoticeSkeletonList(),
            NoticesStatus.failure => NoticesErrorView(
              failure: loadFailure,
              onRetry: () => unawaited(notifier.retryLoad()),
            ),
            NoticesStatus.loaded => const _LoadedNoticesBody(),
          },
        ),
      ),
    );
  }

  void _showRollbackSnackBar(
    BuildContext context,
    WidgetRef ref,
    NoticeActionFeedback feedback,
  ) {
    final notifier = ref.read(noticesControllerProvider.notifier);
    notifier.clearFeedback(feedback.eventId);

    final (message, onRetry) = switch (feedback) {
      MarkSingleReadFailedFeedback(:final noticeId) => (
        context.tr('notices.error.mark_single_failed'),
        () => unawaited(notifier.retryMarkNoticeAsRead(noticeId)),
      ),
      MarkAllReadFailedFeedback() => (
        context.tr('notices.error.mark_all_failed'),
        () => unawaited(notifier.markAllAsRead()),
      ),
    };

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          action: SnackBarAction(
            label: context.tr('common.retry_upper'),
            onPressed: onRetry,
          ),
        ),
      );
  }
}

class _LoadedNoticesBody extends ConsumerWidget {
  const _LoadedNoticesBody();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeFilter = ref.watch(activeNoticeFilterProvider);
    final totalNoticesCount = ref.watch(
      noticesControllerProvider.select((state) => state.notices.length),
    );
    final visibleNotices = ref.watch(visibleNoticesProvider);
    final expandedNoticeId = ref.watch(
      noticesControllerProvider.select((state) => state.expandedNoticeId),
    );
    final notifier = ref.read(noticesControllerProvider.notifier);

    return Column(
      children: <Widget>[
        NoticeFilterBar(
          activeFilter: activeFilter,
          onFilterSelected: notifier.selectFilter,
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: notifier.refresh,
            child: totalNoticesCount == 0
                ? const NoticesEmptyView(variant: NoticesEmptyVariant.noNotices)
                : visibleNotices.isEmpty
                ? const NoticesEmptyView(
                    variant: NoticesEmptyVariant.allCaughtUp,
                  )
                : ListView.separated(
                    key: const ValueKey<String>('notices_list_view'),
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.lg,
                      AppSpacing.xs,
                      AppSpacing.lg,
                      AppSpacing.xxl,
                    ),
                    itemCount: visibleNotices.length,
                    separatorBuilder: (_, _) =>
                        const SizedBox(height: AppSpacing.md),
                    itemBuilder: (context, index) {
                      final notice = visibleNotices[index];
                      return NoticeCard(
                        key: ValueKey<String>('notice_card_${notice.id}'),
                        notice: notice,
                        isExpanded: expandedNoticeId == notice.id,
                        onTap: () =>
                            unawaited(notifier.onNoticeTapped(notice.id)),
                      );
                    },
                  ),
          ),
        ),
      ],
    );
  }
}

class _PreferencesActionButton extends ConsumerWidget {
  const _PreferencesActionButton();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasArmedDebugFailure =
        kDebugMode &&
        ref.watch(
          debugFailureSimulatorProvider.select(
            (config) =>
                config.failNextLoad ||
                config.failNextIndividualSave ||
                config.failNextMarkAllSave,
          ),
        );

    return IconButton(
      key: const ValueKey<String>('preferences_action_button'),
      tooltip: context.tr('preferences.tooltip'),
      constraints: const BoxConstraints(
        minWidth: AppSpacing.minTouchTarget,
        minHeight: AppSpacing.minTouchTarget,
      ),
      onPressed: () => unawaited(PreferencesAndDebugSheet.show(context)),
      icon: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          Icon(
            Icons.tune_rounded,
            size: 21,
            color: context.colorScheme.onSurfaceVariant,
          ),
          if (hasArmedDebugFailure)
            Positioned(
              right: -2,
              top: -2,
              child: Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: context.colorScheme.error,
                  shape: BoxShape.circle,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
