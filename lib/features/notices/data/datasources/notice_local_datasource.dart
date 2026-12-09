import 'dart:convert';

import 'package:notice_board/core/constants/app_constants.dart';
import 'package:notice_board/core/errors/exceptions.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PersistedReadSnapshot {
  const PersistedReadSnapshot({
    this.readById = const <String, bool>{},
    this.allMarkedRead = false,
  });

  final Map<String, bool> readById;
  final bool allMarkedRead;
}

abstract interface class NoticeLocalDataSource {
  PersistedReadSnapshot getPersistedReadSnapshot();

  Future<void> saveNoticeReadState({
    required String noticeId,
    required bool isRead,
  });

  Future<void> saveAllMarkedRead({required Iterable<String> knownNoticeIds});
}

class NoticeLocalDataSourceImpl implements NoticeLocalDataSource {
  const NoticeLocalDataSourceImpl(this._preferences);

  final SharedPreferences _preferences;

  @override
  PersistedReadSnapshot getPersistedReadSnapshot() {
    final allMarkedRead =
        _preferences.getBool(AppConstants.persistedAllMarkedReadKey) ?? false;
    final rawJson = _preferences.getString(AppConstants.persistedReadStatesKey);
    if (rawJson == null || rawJson.isEmpty) {
      return PersistedReadSnapshot(allMarkedRead: allMarkedRead);
    }

    try {
      final decoded = jsonDecode(rawJson);
      if (decoded is! Map<String, dynamic>) {
        return PersistedReadSnapshot(allMarkedRead: allMarkedRead);
      }

      final readById = <String, bool>{};
      for (final entry in decoded.entries) {
        final value = entry.value;
        if (value is bool) {
          readById[entry.key] = value;
        }
      }

      return PersistedReadSnapshot(
        readById: Map<String, bool>.unmodifiable(readById),
        allMarkedRead: allMarkedRead,
      );
    } on FormatException {
      return PersistedReadSnapshot(allMarkedRead: allMarkedRead);
    }
  }

  @override
  Future<void> saveNoticeReadState({
    required String noticeId,
    required bool isRead,
  }) async {
    final current = Map<String, bool>.of(getPersistedReadSnapshot().readById);
    current[noticeId] = isRead;
    await _persistMap(current);
  }

  @override
  Future<void> saveAllMarkedRead({
    required Iterable<String> knownNoticeIds,
  }) async {
    final current = Map<String, bool>.of(getPersistedReadSnapshot().readById);
    for (final id in knownNoticeIds) {
      current[id] = true;
    }

    await _persistMap(current);
    final savedFlag = await _preferences.setBool(
      AppConstants.persistedAllMarkedReadKey,
      true,
    );
    if (!savedFlag) {
      throw const CacheException('Failed to persist bulk read state.');
    }
  }

  Future<void> _persistMap(Map<String, bool> map) async {
    final encoded = jsonEncode(map);
    final saved = await _preferences.setString(
      AppConstants.persistedReadStatesKey,
      encoded,
    );
    if (!saved) {
      throw const CacheException('Failed to persist notice read state.');
    }
  }
}
