import 'package:dio/dio.dart';

import '../models/moderation.dart';
import '../repositories/moderation_repository.dart';
import 'api_client.dart';
import 'api_error.dart';

class HttpModerationRepository implements ModerationRepository {
  HttpModerationRepository({Dio? dio}) : _dio = dio ?? apiClient.dio;
  final Dio _dio;

  @override
  Future<void> report(ModerationTarget target, ReportReason reason) =>
      _guard(() async {
        // Reviews have their own report endpoints.
        final reviewPath = switch (target.type) {
          ModerationTargetType.review => '/reviews/${target.id}/report/',
          ModerationTargetType.tutorReview =>
            '/tutor-reviews/${target.id}/report/',
          _ => null,
        };
        await _dio.post(
          reviewPath ?? '/reports/',
          data: {
            if (reviewPath == null) ..._targetFields(target),
            'reason': reason.name,
          },
        );
      });

  @override
  Future<List<BlockedUser>> blocks() => _guard(() async {
    final users = <BlockedUser>[];
    var page = 1;
    bool hasNext;
    do {
      final response = await _dio.get(
        '/blocks/',
        queryParameters: {'page': page},
      );
      final data = response.data as Map;
      for (final item in data['results'] as List) {
        users.add(BlockedUser.fromJson(Map<String, dynamic>.from(item as Map)));
      }
      hasNext = data['next'] != null;
      page++;
    } while (hasNext);
    return List.unmodifiable(users);
  });

  @override
  Future<BlockedUser> block(String userId, {ModerationTarget? from}) =>
      _guard(() async {
        final response = await _dio.post(
          '/blocks/',
          data: {'user_id': userId, if (from != null) ..._targetFields(from)},
        );
        return BlockedUser.fromJson(
          Map<String, dynamic>.from(response.data as Map),
        );
      });

  @override
  Future<void> unblock(String userId) =>
      _guard(() => _dio.delete('/blocks/${Uri.encodeComponent(userId)}/'));

  Map<String, String> _targetFields(ModerationTarget target) => {
    'target_type': target.type.apiKey,
    'target_id': target.id,
  };

  Future<T> _guard<T>(Future<T> Function() request) async {
    try {
      return await request();
    } on DioException catch (e) {
      final status = e.response?.statusCode;
      throw ModerationException(
        apiErrorMessage(e),
        rejected: status == 400 || status == 404,
      );
    }
  }
}
