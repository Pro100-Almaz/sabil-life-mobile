/// Kinds of user-generated content that can be reported or blocked from.
/// [apiKey] is the backend's `target_type`.
enum ModerationTargetType {
  listing('listing'),
  event('event'),
  tutorProfile('tutor_profile'),
  review('review'),
  tutorReview('tutor_review');

  const ModerationTargetType(this.apiKey);
  final String apiKey;
}

/// Reasons offered in the report sheet; names are the backend's `reason` keys.
enum ReportReason { spam, offensive, harassment, sexual, falseInfo, other }

/// One piece of content, and the user behind it.
class ModerationTarget {
  const ModerationTarget({
    required this.type,
    required this.id,
    this.ownerId,
    this.ownerName,
  });

  final ModerationTargetType type;
  final String id;

  /// Public UUID of the author. Null for listings nobody owns, which can be
  /// reported but not blocked.
  final String? ownerId;

  /// Null when the backend doesn't expose it (listing owners).
  final String? ownerName;
}

/// A user the signed-in account has blocked.
class BlockedUser {
  const BlockedUser({required this.userId, required this.name});

  final String userId;
  final String name;

  factory BlockedUser.fromJson(Map<String, dynamic> json) => BlockedUser(
    userId: json['user_id'] as String,
    name: json['name'] as String,
  );
}
