import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:notice_board/core/constants/app_constants.dart';
import 'package:notice_board/features/notices/data/datasources/notice_local_datasource.dart';
import 'package:notice_board/features/notices/data/models/notice_model.dart';

class MockApiConfig {
  const MockApiConfig({
    this.initialLoadDelay = AppConstants.initialLoadDelay,
    this.normalRequestDelay = AppConstants.normalRequestDelay,
  });

  static const MockApiConfig instant = MockApiConfig(
    initialLoadDelay: Duration.zero,
    normalRequestDelay: Duration.zero,
  );

  final Duration initialLoadDelay;
  final Duration normalRequestDelay;
}

/// Dio [HttpClientAdapter] that simulates the school notices backend in memory.
///
/// Responsibilities:
/// - Serves `GET /notices`, `GET /notices?filter=unread`,
///   `POST /notices/{id}/read`, and `POST /notices/read-all`.
/// - Seeds initial state from `assets/data/notices.json` merged with persisted
///   local read overrides (local overrides always take precedence over seed
///   flags so state survives app restarts).
/// - Applies configurable response delays (5s initial load, ~500ms normal).
/// - Supports one-shot failure simulation without mutating in-memory state on
///   failed operations.
class MockNoticesHttpClientAdapter implements HttpClientAdapter {
  MockNoticesHttpClientAdapter({
    this.config = const MockApiConfig(),
    Future<String> Function()? seedJsonLoader,
    PersistedReadSnapshot Function()? initialPersistedStatesReader,
    bool Function()? consumeFailLoad,
    bool Function()? consumeFailIndividualSave,
    bool Function()? consumeFailMarkAllSave,
    DateTime Function()? clock,
  }) : _seedJsonLoader = seedJsonLoader ?? _defaultSeedLoader,
       _initialPersistedStatesReader =
           initialPersistedStatesReader ?? _emptySnapshotReader,
       _consumeFailLoad = consumeFailLoad ?? _neverFail,
       _consumeFailIndividualSave = consumeFailIndividualSave ?? _neverFail,
       _consumeFailMarkAllSave = consumeFailMarkAllSave ?? _neverFail,
       _clock = clock ?? _defaultUtcClock;

  static final RegExp _singleReadRoutePattern = RegExp(
    r'^/notices/([^/]+)/read$',
  );

  final MockApiConfig config;
  final Future<String> Function() _seedJsonLoader;
  final PersistedReadSnapshot Function() _initialPersistedStatesReader;
  final bool Function() _consumeFailLoad;
  final bool Function() _consumeFailIndividualSave;
  final bool Function() _consumeFailMarkAllSave;
  final DateTime Function() _clock;

  List<NoticeModel>? _inMemoryNotices;
  Future<void>? _initializationFuture;
  bool _isInitialGetRequest = true;

  static Future<String> _defaultSeedLoader() {
    return rootBundle.loadString(AppConstants.noticesSeedAssetPath);
  }

  static PersistedReadSnapshot _emptySnapshotReader() {
    return const PersistedReadSnapshot();
  }

  static bool _neverFail() => false;

  static DateTime _defaultUtcClock() => DateTime.now().toUtc();

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    await _ensureInitialized();

    final method = options.method.toUpperCase();
    final path = options.uri.path;

    if (method == 'GET' && path == AppConstants.noticesEndpoint) {
      return _handleGetNotices(options);
    }

    if (method == 'POST' && path == AppConstants.markAllReadEndpoint) {
      return _handleMarkAllRead();
    }

    final singleMatch = _singleReadRoutePattern.firstMatch(path);
    if (method == 'POST' && singleMatch != null) {
      final noticeId = Uri.decodeComponent(singleMatch.group(1)!);
      return _handleMarkSingleRead(noticeId);
    }

    return _jsonResponse(
      statusCode: 404,
      body: <String, Object?>{'error': 'Endpoint not found: $method $path'},
    );
  }

  Future<void> _ensureInitialized() {
    if (_inMemoryNotices != null) {
      return Future<void>.value();
    }
    return _initializationFuture ??= _initializeStore();
  }

  Future<void> _initializeStore() async {
    try {
      final rawJson = await _seedJsonLoader();
      final decoded = jsonDecode(rawJson);
      if (decoded is! Map<String, dynamic>) {
        throw const FormatException('Root notices seed JSON must be a Map.');
      }

      final rawList = decoded['notices'];
      if (rawList is! List<dynamic>) {
        throw const FormatException('"notices" field must be a JSON array.');
      }

      final persisted = _initialPersistedStatesReader();
      final seededNotices = <NoticeModel>[];

      for (final item in rawList) {
        if (item is Map<String, dynamic>) {
          final model = NoticeModel.fromJson(item);
          final persistedOverride = persisted.readById[model.id];
          final effectiveIsRead =
              persistedOverride ??
              (persisted.allMarkedRead ? true : model.isRead);
          seededNotices.add(model.copyWith(isRead: effectiveIsRead));
        }
      }

      _inMemoryNotices = seededNotices;
    } catch (_) {
      _initializationFuture = null;
      rethrow;
    }
  }

  Future<ResponseBody> _handleGetNotices(RequestOptions options) async {
    final delay = _isInitialGetRequest
        ? config.initialLoadDelay
        : config.normalRequestDelay;
    _isInitialGetRequest = false;
    await _applyDelay(delay);

    if (_consumeFailLoad()) {
      return _jsonResponse(
        statusCode: 503,
        body: const <String, Object?>{'error': 'Simulated load failure.'},
      );
    }

    final notices = _inMemoryNotices!;
    final filterParam = options.uri.queryParameters['filter'];
    final resultNotices = filterParam == 'unread'
        ? notices.where((notice) => !notice.isRead).toList(growable: false)
        : List<NoticeModel>.unmodifiable(notices);

    return _jsonResponse(
      statusCode: 200,
      body: <String, Object?>{
        'server_time': _clock().toUtc().toIso8601String(),
        'notices': resultNotices
            .map((notice) => notice.toJson())
            .toList(growable: false),
      },
    );
  }

  Future<ResponseBody> _handleMarkSingleRead(String noticeId) async {
    await _applyDelay(config.normalRequestDelay);

    if (_consumeFailIndividualSave()) {
      return _jsonResponse(
        statusCode: 500,
        body: const <String, Object?>{
          'error': 'Simulated individual save failure.',
        },
      );
    }

    final notices = _inMemoryNotices!;
    final index = notices.indexWhere((notice) => notice.id == noticeId);
    if (index == -1) {
      return _jsonResponse(
        statusCode: 404,
        body: <String, Object?>{'error': 'Notice "$noticeId" not found.'},
      );
    }

    notices[index] = notices[index].copyWith(isRead: true);

    return _jsonResponse(
      statusCode: 200,
      body: <String, Object?>{'id': noticeId, 'is_read': true},
    );
  }

  Future<ResponseBody> _handleMarkAllRead() async {
    await _applyDelay(config.normalRequestDelay);

    if (_consumeFailMarkAllSave()) {
      return _jsonResponse(
        statusCode: 500,
        body: const <String, Object?>{'error': 'Simulated bulk save failure.'},
      );
    }

    final notices = _inMemoryNotices!;
    var updatedCount = 0;

    for (var i = 0; i < notices.length; i++) {
      if (!notices[i].isRead) {
        notices[i] = notices[i].copyWith(isRead: true);
        updatedCount++;
      }
    }

    return _jsonResponse(
      statusCode: 200,
      body: <String, Object?>{'updated': updatedCount},
    );
  }

  Future<void> _applyDelay(Duration duration) async {
    if (duration > Duration.zero) {
      await Future<void>.delayed(duration);
    }
  }

  ResponseBody _jsonResponse({
    required int statusCode,
    required Map<String, Object?> body,
  }) {
    return ResponseBody.fromString(
      jsonEncode(body),
      statusCode,
      headers: <String, List<String>>{
        Headers.contentTypeHeader: <String>[Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
