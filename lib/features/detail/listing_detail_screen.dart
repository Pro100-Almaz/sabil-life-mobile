import '../provider_subscriptions/provider_follow_button.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/state/auth_provider.dart';
import '../../core/state/favorites_provider.dart';
import '../../core/state/masterclass_provider.dart';
import '../../core/state/moderation_provider.dart';
import '../../core/state/provider_providers.dart';
import '../../core/state/filter_provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';
import '../../core/util/distance.dart';
import '../../core/util/meeting_link.dart';
import '../../core/util/listing_contact.dart';
import '../../core/util/tutor_label.dart';
import '../../core/util/directions.dart';
import '../../data/api/api_config.dart';
import '../../data/mock/mock_masterclasses.dart';
import '../../data/mock/mock_tutors.dart';
import '../../data/models/tutor.dart';
import '../../data/models/listing.dart';
import '../../data/models/moderation.dart';
import '../moderation/widgets/moderation_menu_button.dart';
import '../../data/models/masterclass_info.dart';
import '../../data/models/review.dart';
import '../../data/repositories/favorites_repository.dart';
import '../../data/repositories/review_repository.dart';
import '../../shared/widgets/app_button.dart';
import '../../shared/widgets/saved_confirmation.dart';
import '../../shared/widgets/star_rating.dart';
import '../family/widgets/listing_enroll_cta.dart';
import '../family/widgets/request_cta.dart';
import '../tutoring/widgets/tutor_profile_sheet.dart';
import 'widgets/image_carousel.dart';
import '../events/listing_event_card.dart';
import '../../data/models/listing_event.dart';
import 'widgets/info_tile.dart';
import 'widgets/rating_row.dart';

class ListingDetailScreen extends ConsumerWidget {
  const ListingDetailScreen({super.key, required this.listingId});

  final String listingId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final asyncListing = ref.watch(catalogDetailProvider(listingId));

    return asyncListing.when(
      // Signing in on this page can reload it (home location changes); keep
      // the content so the action that asked for sign-in can finish.
      skipLoadingOnReload: true,
      loading: () => Scaffold(
        appBar: AppBar(),
        body: const Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
      ),
      error: (e, _) => Scaffold(
        appBar: AppBar(),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(l10n.genericLoadError, textAlign: TextAlign.center),
              const SizedBox(height: AppSpacing.md),
              TextButton(
                onPressed: () =>
                    ref.invalidate(catalogDetailProvider(listingId)),
                child: Text(l10n.retry),
              ),
            ],
          ),
        ),
      ),
      data: (listing) => _DetailBody(listing: listing),
    );
  }
}

class _DetailBody extends ConsumerWidget {
  const _DetailBody({required this.listing});

  final Listing listing;

  /// The owner was just blocked, so this page must not stay open.
  void _leave(BuildContext context) {
    if (!context.mounted) return;
    context.canPop() ? context.pop() : context.go('/');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final isSaved = ref.watch(favoritesProvider).contains(listing.id);
    final asyncReviews = ref.watch(listingReviewsProvider(listing.id));
    final moderation = ref.watch(moderationProvider);
    final reviews = (asyncReviews.valueOrNull ?? const <Review>[])
        .where((r) => !moderation.hides(r))
        .toList();
    final origin = ref.watch(effectiveDistanceOriginProvider);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 300,
            backgroundColor: AppColors.surface,
            leading: Padding(
              padding: const EdgeInsets.all(AppSpacing.sm),
              child: _CircleIconButton(
                icon: Icons.arrow_back,
                onTap: () => context.pop(),
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.all(AppSpacing.sm),
                child: ModerationMenuButton(
                  target: ModerationTarget(
                    type: ModerationTargetType.listing,
                    id: listing.id,
                    ownerId: listing.ownerId,
                  ),
                  onBlocked: () => _leave(context),
                  child: const _CircleIcon(icon: Icons.more_vert),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: ImageCarousel(
                imageUrls: listing.imageUrlsOrEmpty,
                listingId: listing.id,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xxl),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(listing.title, style: AppTypography.display),
                  const SizedBox(height: AppSpacing.xs),
                  Text(listing.subtitle, style: AppTypography.caption),
                  if (listing.ownerId != null) ...[
                    const SizedBox(height: AppSpacing.md),
                    ProviderFollowButton(providerId: listing.ownerId!),
                  ],
                  const SizedBox(height: AppSpacing.md),
                  RatingRow(
                    rating: listing.rating,
                    reviewCount: listing.reviewCount,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Row(
                    children: [
                      const Icon(
                        Icons.place_outlined,
                        size: 16,
                        color: AppColors.textSecondary,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Text(listing.neighborhood, style: AppTypography.caption),
                      if (origin != null) ...[
                        Text(' · ', style: AppTypography.caption),
                        Text(
                          l10n.distanceAway(
                            listing.displayDistanceLabel(origin),
                          ),
                          style: AppTypography.caption,
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    listing.priceFromQar == 0
                        ? l10n.free
                        : l10n.fromPrice('${listing.priceFromQar}'),
                    style: AppTypography.h3,
                  ),
                  if (listing.category == CategoryType.masterclasses &&
                      listing.startsAt != null) ...[
                    const SizedBox(height: AppSpacing.md),
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceAlt,
                        borderRadius: BorderRadius.circular(AppRadius.card),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            listing.eventType == MasterclassEventType.oneTime
                                ? Icons.event_outlined
                                : Icons.event_repeat_outlined,
                            color: AppColors.primary,
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  listing.eventType ==
                                          MasterclassEventType.oneTime
                                      ? l10n.eventOneTime
                                      : l10n.eventOngoing,
                                  style: AppTypography.label,
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  DateFormat(
                                    'EEE, d MMM yyyy · HH:mm',
                                    Localizations.localeOf(context).toString(),
                                  ).format(listing.startsAt!),
                                  style: AppTypography.caption,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  if (listing.category == CategoryType.masterclasses &&
                      mockMasterclassInfo[listing.id] != null) ...[
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: AppSpacing.xl),
                      child: Divider(),
                    ),
                    _SessionPicker(
                      listingId: listing.id,
                      info: mockMasterclassInfo[listing.id]!,
                    ),
                  ],
                  if (listing.category == CategoryType.tutoring &&
                      tutorsForListing(listing.id).isNotEmpty) ...[
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: AppSpacing.xl),
                      child: Divider(),
                    ),
                    _TutorsRail(listingId: listing.id),
                  ],
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: AppSpacing.xl),
                    child: Divider(),
                  ),
                  Text(l10n.highlights, style: AppTypography.h2),
                  const SizedBox(height: AppSpacing.md),
                  for (final highlight in listing.highlights)
                    InfoTile(text: highlight),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: AppSpacing.xl),
                    child: Divider(),
                  ),
                  Text(l10n.about, style: AppTypography.h2),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    listing.description,
                    style: AppTypography.body.copyWith(height: 1.5),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: AppSpacing.xl),
                    child: Divider(),
                  ),
                  Text(l10n.details, style: AppTypography.h2),
                  const SizedBox(height: AppSpacing.md),
                  if (listing.category == CategoryType.masterclasses &&
                      listing.isOnline &&
                      listing.meetingUrl.trim().isNotEmpty) ...[
                    AppButton(
                      label: l10n.joinMeeting,
                      icon: Icons.videocam_outlined,
                      expanded: true,
                      onPressed: () async {
                        final messenger = ScaffoldMessenger.of(context);
                        final opened = await openMeetingLink(
                          listing.meetingUrl,
                        );
                        if (!opened) {
                          messenger.showSnackBar(
                            SnackBar(content: Text(l10n.meetingLinkError)),
                          );
                        }
                      },
                    ),
                  ] else ...[
                    ClipRRect(
                      borderRadius: BorderRadius.circular(AppRadius.card),
                      child: SizedBox(
                        height: 180,
                        child: FlutterMap(
                          options: MapOptions(
                            initialCenter: LatLng(listing.lat, listing.lng),
                            initialZoom: 14,
                            interactionOptions: const InteractionOptions(
                              flags: InteractiveFlag.none,
                            ),
                          ),
                          children: [
                            TileLayer(
                              urlTemplate: mapTileUrlTemplate,
                              userAgentPackageName: 'io.sabilLife.app',
                            ),
                            MarkerLayer(
                              markers: [
                                Marker(
                                  point: LatLng(listing.lat, listing.lng),
                                  width: 36,
                                  height: 36,
                                  child: const Icon(
                                    Icons.place,
                                    size: 36,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AppButton(
                      label: l10n.viewOnMap,
                      variant: AppButtonVariant.outlined,
                      icon: Icons.map_outlined,
                      expanded: true,
                      onPressed: () => context.go('/map?listing=${listing.id}'),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AppButton(
                      label: l10n.directions,
                      variant: AppButtonVariant.outlined,
                      icon: Icons.directions_outlined,
                      expanded: true,
                      onPressed: () async {
                        final messenger = ScaffoldMessenger.of(context);
                        final ok = await openDirections(
                          lat: listing.lat,
                          lng: listing.lng,
                        );
                        if (!ok) {
                          messenger.showSnackBar(
                            SnackBar(content: Text(l10n.directionsError)),
                          );
                        }
                      },
                    ),
                  ],
                  if (listing.category == CategoryType.masterclasses &&
                      listing.registrationUrl.trim().isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.md),
                    AppButton(
                      label: l10n.registerForMasterclass,
                      variant: AppButtonVariant.outlined,
                      icon: Icons.open_in_new,
                      expanded: true,
                      onPressed: () async {
                        final messenger = ScaffoldMessenger.of(context);
                        final uri = Uri.tryParse(
                          listing.registrationUrl.trim(),
                        );
                        final opened =
                            uri != null &&
                            await launchUrl(
                              uri,
                              mode: LaunchMode.externalApplication,
                            );

                        if (!opened) {
                          messenger.showSnackBar(
                            SnackBar(content: Text(l10n.invalidUrl)),
                          );
                        }
                      },
                    ),
                  ],
                  if (listing.contacts.isNotEmpty) ...[
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: AppSpacing.xl),
                      child: Divider(),
                    ),
                    _ListingContacts(contacts: listing.contacts),
                  ],

                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: AppSpacing.xl),
                    child: Divider(),
                  ),
                  Row(
                    children: [
                      const Icon(Icons.star, size: 18, color: AppColors.star),
                      const SizedBox(width: AppSpacing.xs),
                      Text(
                        '${listing.rating.toStringAsFixed(1)} · '
                        '${l10n.reviews(listing.reviewCount)}',
                        style: AppTypography.h2.copyWith(fontSize: 18),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  if (asyncReviews.isLoading)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.all(AppSpacing.lg),
                        child: CircularProgressIndicator(
                          color: AppColors.primary,
                          strokeWidth: 2,
                        ),
                      ),
                    )
                  else
                    for (final review in reviews) ...[
                      _ReviewTile(review: review, listingId: listing.id),
                      const SizedBox(height: AppSpacing.xl),
                    ],
                  _WriteReviewCta(listingId: listing.id),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: AppSpacing.xl),
                    child: Divider(),
                  ),
                  Text(l10n.listingEvents, style: AppTypography.h2),
                  const SizedBox(height: AppSpacing.md),
                  if (listing.events.isEmpty) Text(l10n.eventNoEvents),
                  for (final event in latestListingEvents(listing.events))
                    ListingEventCard(
                      event: event,
                      menu: ModerationMenuButton(
                        target: ModerationTarget(
                          type: ModerationTargetType.event,
                          id: event.id,
                          ownerId: listing.ownerId,
                        ),
                        onBlocked: () => _leave(context),
                      ),
                    ),
                  if (listing.events.length > 2)
                    TextButton(
                      onPressed: () =>
                          context.push('/listing/${listing.id}/events'),
                      child: Text(l10n.eventViewAll),
                    ),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: AppColors.surface,
          border: Border(top: BorderSide(color: AppColors.divider)),
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.xxl,
          vertical: AppSpacing.md,
        ),
        child: SafeArea(
          child: Row(
            children: [
              if (listing.category == CategoryType.tutoring)
                Expanded(child: RequestCta(listingId: listing.id))
              else if (listing.category == CategoryType.masterclasses)
                Expanded(child: ListingEnrollmentCta(listingId: listing.id))
              else
                Expanded(
                  child: AppButton(
                    label: isSaved ? l10n.saved : l10n.save,
                    icon: isSaved ? Icons.favorite : Icons.favorite_border,
                    onPressed: () async {
                      final wasSaved = ref
                          .read(favoritesProvider)
                          .contains(listing.id);
                      try {
                        await ref
                            .read(favoritesProvider.notifier)
                            .toggle(listing.id);
                        if (!context.mounted) return;
                        if (!wasSaved) showSavedConfirmation(context);
                      } on FavoritesException catch (e) {
                        if (!context.mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(e.message),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      }
                    },
                  ),
                ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: AppButton(
                  label: l10n.share,
                  variant: AppButtonVariant.outlined,
                  icon: Icons.ios_share,
                  onPressed: () {
                    Clipboard.setData(
                      ClipboardData(text: 'sabil.life/listing/${listing.id}'),
                    );
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(l10n.linkCopied)));
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ListingContacts extends StatelessWidget {
  const _ListingContacts({required this.contacts});

  final List<ListingContact> contacts;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final directContacts = contacts
        .where(
          (contact) =>
              contact.type == ListingContactType.phone ||
              contact.type == ListingContactType.email,
        )
        .toList();
    final webContacts = contacts
        .where(
          (contact) =>
              contact.type != ListingContactType.phone &&
              contact.type != ListingContactType.email,
        )
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (directContacts.isNotEmpty) ...[
          Text(l10n.contacts, style: AppTypography.h2),
          const SizedBox(height: AppSpacing.md),
          for (final contact in directContacts)
            _ContactButton(contact: contact),
        ],
        if (directContacts.isNotEmpty && webContacts.isNotEmpty)
          const SizedBox(height: AppSpacing.xl),
        if (webContacts.isNotEmpty) ...[
          Text(l10n.websitesAndSocialNetworks, style: AppTypography.h2),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              for (final contact in webContacts)
                _SocialContactButton(contact: contact),
            ],
          ),
        ],
      ],
    );
  }
}

class _ContactButton extends StatelessWidget {
  const _ContactButton({required this.contact});

  final ListingContact contact;

  @override
  Widget build(BuildContext context) {
    final label = contact.label.trim().isEmpty
        ? contact.value
        : contact.label.trim();
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Material(
        color: AppColors.surfaceAlt,
        borderRadius: BorderRadius.circular(AppRadius.card),
        child: ListTile(
          leading: Icon(
            contact.type == ListingContactType.phone
                ? Icons.phone_outlined
                : Icons.email_outlined,
            color: AppColors.primary,
          ),
          title: Text(label),
          subtitle: contact.label.trim().isEmpty ? null : Text(contact.value),
          trailing: const Icon(Icons.open_in_new, size: 18),
          onTap: () => _openContact(context, contact),
        ),
      ),
    );
  }
}

class _SocialContactButton extends StatelessWidget {
  const _SocialContactButton({required this.contact});

  final ListingContact contact;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final fallbackLabel = switch (contact.type) {
      ListingContactType.website => l10n.contactWebsite,
      ListingContactType.whatsapp => l10n.contactWhatsApp,
      ListingContactType.instagram => l10n.contactInstagram,
      ListingContactType.telegram => l10n.contactTelegram,
      ListingContactType.phone => l10n.contactPhone,
      ListingContactType.email => l10n.email,
    };
    final label = contact.label.trim().isEmpty
        ? fallbackLabel
        : contact.label.trim();

    return OutlinedButton.icon(
      onPressed: () => _openContact(context, contact),
      icon: Icon(_contactIcon(contact.type)),
      label: Text(label),
    );
  }
}

IconData _contactIcon(ListingContactType type) {
  return switch (type) {
    ListingContactType.phone => Icons.phone_outlined,
    ListingContactType.email => Icons.email_outlined,
    ListingContactType.website => Icons.language,
    ListingContactType.whatsapp => Icons.chat_outlined,
    ListingContactType.instagram => Icons.camera_alt_outlined,
    ListingContactType.telegram => Icons.send_outlined,
  };
}

Future<void> _openContact(BuildContext context, ListingContact contact) async {
  final messenger = ScaffoldMessenger.of(context);
  final errorMessage = AppLocalizations.of(context)!.contactOpenError;
  final opened = await openListingContact(contact);
  if (!opened) {
    messenger.showSnackBar(SnackBar(content: Text(errorMessage)));
  }
}

class _SessionPicker extends ConsumerWidget {
  const _SessionPicker({required this.listingId, required this.info});

  final String listingId;
  final MasterclassInfo info;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();

    final sessions =
        info.sessions.where((s) => s.start.isAfter(DateTime.now())).toList()
          ..sort((a, b) => a.start.compareTo(b.start));
    if (sessions.isEmpty) return const SizedBox.shrink();

    final selectedIndex = (ref.watch(selectedSessionProvider)[listingId] ?? 0)
        .clamp(0, sessions.length - 1);
    final selected = sessions[selectedIndex];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.pickDate, style: AppTypography.h2),
        const SizedBox(height: AppSpacing.xs),
        Text(
          '${l10n.durationMinutes(info.durationMin)} · '
          '${info.parentAndChild ? l10n.withParent : l10n.dropOff} · '
          '${info.sessionsCount > 1 ? l10n.seriesCount(info.sessionsCount) : l10n.oneOffEvent}',
          style: AppTypography.caption,
        ),
        const SizedBox(height: AppSpacing.md),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            for (var i = 0; i < sessions.length; i++)
              GestureDetector(
                onTap: () => ref
                    .read(selectedSessionProvider.notifier)
                    .select(listingId, i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.sm,
                  ),
                  decoration: BoxDecoration(
                    color: i == selectedIndex
                        ? AppColors.surfaceAlt
                        : AppColors.surface,
                    borderRadius: BorderRadius.circular(AppRadius.button),
                    border: Border.all(
                      color: i == selectedIndex
                          ? AppColors.textPrimary
                          : AppColors.border,
                      width: i == selectedIndex ? 1.5 : 1,
                    ),
                  ),
                  child: Text(
                    '${DateFormat('EEE, d MMM', locale).format(sessions[i].start)} · '
                    '${DateFormat('HH:mm', locale).format(sessions[i].start)}',
                    style: AppTypography.label,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          l10n.seatsLeft(selected.seatsLeft),
          style: AppTypography.label.copyWith(
            color: selected.seatsLeft <= 5
                ? AppColors.primary
                : AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}

class _TutorsRail extends StatelessWidget {
  const _TutorsRail({required this.listingId});

  final String listingId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final tutors = tutorsForListing(listingId);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.ourTutors, style: AppTypography.h2),
        const SizedBox(height: AppSpacing.md),
        SizedBox(
          height: 150,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: tutors.length,
            separatorBuilder: (context, index) =>
                const SizedBox(width: AppSpacing.md),
            itemBuilder: (context, index) {
              final tutor = tutors[index];
              return GestureDetector(
                onTap: () => showTutorProfileSheet(context, tutor),
                child: Container(
                  width: 130,
                  padding: const EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppRadius.card),
                    border: Border.all(color: AppColors.divider),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipOval(
                        child: CachedNetworkImage(
                          imageUrl: tutor.avatarDisplayUrl,
                          width: 48,
                          height: 48,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Container(
                            width: 48,
                            height: 48,
                            color: AppColors.surfaceAlt,
                          ),
                          errorWidget: (context, url, error) => Container(
                            width: 48,
                            height: 48,
                            color: AppColors.surfaceAlt,
                            child: const Icon(
                              Icons.person_outline,
                              color: AppColors.textTertiary,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        tutor.name,
                        style: AppTypography.label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        subjectLabel(tutor.subjects.first, l10n),
                        style: AppTypography.small,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const Spacer(),
                      Text(
                        l10n.perHour('${tutor.pricePerHourQar}'),
                        style: AppTypography.small.copyWith(
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _ReviewTile extends ConsumerWidget {
  const _ReviewTile({required this.review, required this.listingId});

  final Review review;
  final String listingId;

  bool _isOwner(AuthState auth) {
    if (!auth.isAuthenticated) return false;
    return review.authorId != null && review.authorId == auth.user!.id;
  }

  Future<void> _deleteReview(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.deleteReview),
        content: Text(l10n.deleteReviewConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(
              l10n.delete,
              style: const TextStyle(color: AppColors.primary),
            ),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      await ref.read(reviewRepositoryProvider).delete(review.id);
      ref.invalidate(listingReviewsProvider(listingId));
      ref.invalidate(catalogDetailProvider(listingId));
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.reviewDeleted),
          behavior: SnackBarBehavior.floating,
        ),
      );
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final auth = ref.watch(authProvider);
    final isOwner = _isOwner(auth);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: AppColors.surfaceAlt,
              child: Text(
                review.author.characters.first,
                style: AppTypography.label,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(review.author, style: AppTypography.label),
                  Text(
                    l10n.monthsAgo(review.monthsAgo),
                    style: AppTypography.small,
                  ),
                ],
              ),
            ),
            StarRating(rating: review.rating.toDouble()),
            if (!isOwner)
              ModerationMenuButton(
                target: ModerationTarget(
                  type: ModerationTargetType.review,
                  id: review.id,
                  ownerId: review.authorId,
                  ownerName: review.author,
                ),
              )
            else
              PopupMenuButton<String>(
                icon: const Icon(
                  Icons.more_vert,
                  size: 20,
                  color: AppColors.textSecondary,
                ),
                padding: EdgeInsets.zero,
                onSelected: (value) {
                  if (value == 'edit') {
                    showReviewSheet(
                      context: context,
                      ref: ref,
                      listingId: listingId,
                      existingReview: review,
                    );
                  } else if (value == 'delete') {
                    _deleteReview(context, ref);
                  }
                },
                itemBuilder: (_) => [
                  PopupMenuItem(
                    value: 'edit',
                    child: Row(
                      children: [
                        const Icon(Icons.edit_outlined, size: 18),
                        const SizedBox(width: AppSpacing.sm),
                        Text(l10n.editReview),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    value: 'delete',
                    child: Row(
                      children: [
                        const Icon(
                          Icons.delete_outline,
                          size: 18,
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Text(
                          l10n.deleteReview,
                          style: const TextStyle(color: AppColors.primary),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(review.text, style: AppTypography.body.copyWith(height: 1.4)),
      ],
    );
  }
}

void showReviewSheet({
  required BuildContext context,
  required WidgetRef ref,
  required String listingId,
  Review? existingReview,
}) {
  final l10n = AppLocalizations.of(context)!;
  var rating = existingReview?.rating ?? 5;
  final textController = TextEditingController(
    text: existingReview?.text ?? '',
  );
  var submitting = false;

  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (_) => StatefulBuilder(
      builder: (ctx, setModalState) {
        Future<void> submit() async {
          if (textController.text.trim().isEmpty) return;
          setModalState(() => submitting = true);
          try {
            if (existingReview != null) {
              await ref
                  .read(reviewRepositoryProvider)
                  .update(
                    reviewId: existingReview.id,
                    rating: rating,
                    text: textController.text.trim(),
                  );
            } else {
              await ref
                  .read(reviewRepositoryProvider)
                  .create(
                    listingId: listingId,
                    rating: rating,
                    text: textController.text.trim(),
                  );
            }
            ref.invalidate(listingReviewsProvider(listingId));
            ref.invalidate(catalogDetailProvider(listingId));
            if (!ctx.mounted) return;
            Navigator.of(ctx).pop();
            ScaffoldMessenger.of(ctx).showSnackBar(
              SnackBar(
                content: Text(
                  existingReview != null
                      ? l10n.reviewUpdated
                      : l10n.reviewSubmitted,
                ),
                behavior: SnackBarBehavior.floating,
              ),
            );
          } on ReviewException catch (e) {
            if (!ctx.mounted) return;
            Navigator.of(ctx).pop();
            ScaffoldMessenger.of(ctx).showSnackBar(
              SnackBar(
                content: Text(e.message),
                behavior: SnackBarBehavior.floating,
              ),
            );
          } catch (e) {
            if (!ctx.mounted) return;
            Navigator.of(ctx).pop();
            ScaffoldMessenger.of(ctx).showSnackBar(
              SnackBar(
                content: Text(e.toString()),
                behavior: SnackBarBehavior.floating,
              ),
            );
          } finally {
            if (ctx.mounted) setModalState(() => submitting = false);
          }
        }

        final isEditing = existingReview != null;
        return Padding(
          padding: EdgeInsets.only(
            left: AppSpacing.xxl,
            right: AppSpacing.xxl,
            top: AppSpacing.xl,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + AppSpacing.xxl,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                isEditing ? l10n.editReview : l10n.writeReview,
                style: AppTypography.h2,
              ),
              const SizedBox(height: AppSpacing.md),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (i) {
                  final star = i + 1;
                  return GestureDetector(
                    onTap: () => setModalState(() => rating = star),
                    child: Icon(
                      star <= rating ? Icons.star : Icons.star_border,
                      color: AppColors.star,
                      size: 32,
                    ),
                  );
                }),
              ),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: textController,
                maxLines: 4,
                decoration: InputDecoration(
                  hintText: l10n.shareExperience,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              AppButton(
                label: submitting
                    ? (isEditing ? l10n.updating : l10n.submitting)
                    : (isEditing ? l10n.update : l10n.submit),
                expanded: true,
                onPressed: submitting ? () {} : submit,
              ),
            ],
          ),
        );
      },
    ),
  );
}

class _WriteReviewCta extends ConsumerWidget {
  const _WriteReviewCta({required this.listingId});

  final String listingId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final auth = ref.watch(authProvider);

    if (auth.isProvider) return const SizedBox.shrink();

    if (!auth.isAuthenticated) {
      return Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.lg),
        child: AppButton(
          label: l10n.writeReview,
          variant: AppButtonVariant.outlined,
          icon: Icons.rate_review_outlined,
          expanded: true,
          onPressed: () => context.push('/login'),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: AppButton(
        label: l10n.writeReview,
        variant: AppButtonVariant.outlined,
        icon: Icons.rate_review_outlined,
        expanded: true,
        onPressed: () =>
            showReviewSheet(context: context, ref: ref, listingId: listingId),
      ),
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  const _CircleIconButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: _CircleIcon(icon: icon),
    );
  }
}

class _CircleIcon extends StatelessWidget {
  const _CircleIcon({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: DecoratedBox(
        decoration: const BoxDecoration(
          color: AppColors.surface,
          shape: BoxShape.circle,
          boxShadow: AppShadow.soft,
        ),
        child: Icon(icon, size: 20, color: AppColors.textPrimary),
      ),
    );
  }
}
