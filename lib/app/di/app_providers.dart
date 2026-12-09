import 'package:dio/dio.dart';
import 'package:notice_board/core/constants/app_constants.dart';
import 'package:notice_board/core/utils/debug_failure_simulator.dart';
import 'package:notice_board/features/notices/data/datasources/mock_notices_http_client_adapter.dart';
import 'package:notice_board/features/notices/data/datasources/notice_local_datasource.dart';
import 'package:notice_board/features/notices/data/datasources/notice_remote_datasource.dart';
import 'package:notice_board/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:notice_board/features/notices/domain/providers/notice_domain_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'app_providers.g.dart';

@Riverpod(keepAlive: true)
SharedPreferences sharedPreferences(Ref ref) {
  throw UnimplementedError(
    'sharedPreferencesProvider must be overridden with an initialized instance.',
  );
}

@Riverpod(keepAlive: true)
MockApiConfig mockApiConfig(Ref ref) {
  return const MockApiConfig();
}

@Riverpod(keepAlive: true)
NoticeLocalDataSource noticeLocalDataSource(Ref ref) {
  return NoticeLocalDataSourceImpl(ref.watch(sharedPreferencesProvider));
}

@Riverpod(keepAlive: true)
Dio noticesDio(Ref ref) {
  final config = ref.watch(mockApiConfigProvider);
  final localDataSource = ref.watch(noticeLocalDataSourceProvider);
  final failureSimulator = ref.read(debugFailureSimulatorProvider.notifier);

  final dio = Dio(
    BaseOptions(
      baseUrl: AppConstants.mockBaseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
    ),
  );

  dio.httpClientAdapter = MockNoticesHttpClientAdapter(
    config: config,
    initialPersistedStatesReader: localDataSource.getPersistedReadSnapshot,
    consumeFailLoad: failureSimulator.consumeFailNextLoad,
    consumeFailIndividualSave: failureSimulator.consumeFailNextIndividualSave,
    consumeFailMarkAllSave: failureSimulator.consumeFailNextMarkAllSave,
  );

  ref.onDispose(dio.close);
  return dio;
}

@Riverpod(keepAlive: true)
NoticeRemoteDataSource noticeRemoteDataSource(Ref ref) {
  return NoticeRemoteDataSourceImpl(ref.watch(noticesDioProvider));
}

/// Builds the composition-root Riverpod overrides binding domain interfaces
/// to concrete data implementations without introducing data imports into
/// `domain` or `presentation`.
List<Override> buildAppProviderOverrides({
  required SharedPreferences sharedPreferences,
  MockApiConfig? mockApiConfig,
}) {
  return <Override>[
    sharedPreferencesProvider.overrideWithValue(sharedPreferences),
    if (mockApiConfig != null)
      mockApiConfigProvider.overrideWithValue(mockApiConfig),
    noticeRepositoryProvider.overrideWith((ref) {
      return NoticeRepositoryImpl(
        remoteDataSource: ref.watch(noticeRemoteDataSourceProvider),
        localDataSource: ref.watch(noticeLocalDataSourceProvider),
      );
    }),
  ];
}
