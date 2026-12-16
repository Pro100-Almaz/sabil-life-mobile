import '../models/moderation.dart';

class ModerationException implements Exception {
  const ModerationException(this.message, {this.rejected = false});

  final String message;

  /// The server refused the request (4xx), so retrying it is pointless.
  final bool rejected;

  @override
  String toString() => message;
}

/// Reporting content and blocking its authors.
abstract class ModerationRepository {
  /// Reviews, listings, events and tutor profiles. Repeats are accepted.
  Future<void> report(ModerationTarget target, ReportReason reason);

  Future<List<BlockedUser>> blocks();

  /// Blocks [userId]. [from] is the content they were blocked from; the server
  /// passes it on to the moderators, so no separate report is needed.
  Future<BlockedUser> block(String userId, {ModerationTarget? from});

  Future<void> unblock(String userId);
}
