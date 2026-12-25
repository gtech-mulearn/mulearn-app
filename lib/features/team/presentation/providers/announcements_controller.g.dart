// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'announcements_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The announcements list's search and filters. A change reloads the list
/// from page 1.

@ProviderFor(AnnouncementsFilter)
final announcementsFilterProvider = AnnouncementsFilterProvider._();

/// The announcements list's search and filters. A change reloads the list
/// from page 1.
final class AnnouncementsFilterProvider
    extends $NotifierProvider<AnnouncementsFilter, AnnouncementFilter> {
  /// The announcements list's search and filters. A change reloads the list
  /// from page 1.
  AnnouncementsFilterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'announcementsFilterProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$announcementsFilterHash();

  @$internal
  @override
  AnnouncementsFilter create() => AnnouncementsFilter();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AnnouncementFilter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AnnouncementFilter>(value),
    );
  }
}

String _$announcementsFilterHash() =>
    r'dfc9a712f1cc587ed1a1f42b69c4cf6a11195bb3';

/// The announcements list's search and filters. A change reloads the list
/// from page 1.

abstract class _$AnnouncementsFilter extends $Notifier<AnnouncementFilter> {
  AnnouncementFilter build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AnnouncementFilter, AnnouncementFilter>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AnnouncementFilter, AnnouncementFilter>,
              AnnouncementFilter,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Announcements, page by page, narrowed by [AnnouncementsFilter]. Loads on
/// open, on pull-to-refresh and on
/// scroll-to-end; nothing polls. An edit or a delete changes the loaded rows
/// in place, so later pages stay loaded; a send or a delete-all is followed
/// by a refresh of the first page. When the page refetched after a delete
/// doesn't make it onto the list, the next scroll reloads from page 1.

@ProviderFor(AnnouncementsController)
final announcementsControllerProvider = AnnouncementsControllerProvider._();

/// Announcements, page by page, narrowed by [AnnouncementsFilter]. Loads on
/// open, on pull-to-refresh and on
/// scroll-to-end; nothing polls. An edit or a delete changes the loaded rows
/// in place, so later pages stay loaded; a send or a delete-all is followed
/// by a refresh of the first page. When the page refetched after a delete
/// doesn't make it onto the list, the next scroll reloads from page 1.
final class AnnouncementsControllerProvider
    extends
        $AsyncNotifierProvider<AnnouncementsController, AnnouncementsState> {
  /// Announcements, page by page, narrowed by [AnnouncementsFilter]. Loads on
  /// open, on pull-to-refresh and on
  /// scroll-to-end; nothing polls. An edit or a delete changes the loaded rows
  /// in place, so later pages stay loaded; a send or a delete-all is followed
  /// by a refresh of the first page. When the page refetched after a delete
  /// doesn't make it onto the list, the next scroll reloads from page 1.
  AnnouncementsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'announcementsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$announcementsControllerHash();

  @$internal
  @override
  AnnouncementsController create() => AnnouncementsController();
}

String _$announcementsControllerHash() =>
    r'8ce7cdb28306f0aede5157fcdabeb66eacd53065';

/// Announcements, page by page, narrowed by [AnnouncementsFilter]. Loads on
/// open, on pull-to-refresh and on
/// scroll-to-end; nothing polls. An edit or a delete changes the loaded rows
/// in place, so later pages stay loaded; a send or a delete-all is followed
/// by a refresh of the first page. When the page refetched after a delete
/// doesn't make it onto the list, the next scroll reloads from page 1.

abstract class _$AnnouncementsController
    extends $AsyncNotifier<AnnouncementsState> {
  FutureOr<AnnouncementsState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<AnnouncementsState>, AnnouncementsState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<AnnouncementsState>, AnnouncementsState>,
              AsyncValue<AnnouncementsState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
