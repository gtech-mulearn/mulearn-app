// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mentor_tasks_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(mentorTasksRemoteDataSource)
final mentorTasksRemoteDataSourceProvider =
    MentorTasksRemoteDataSourceProvider._();

final class MentorTasksRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          MentorTasksRemoteDataSource,
          MentorTasksRemoteDataSource,
          MentorTasksRemoteDataSource
        >
    with $Provider<MentorTasksRemoteDataSource> {
  MentorTasksRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mentorTasksRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mentorTasksRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<MentorTasksRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MentorTasksRemoteDataSource create(Ref ref) {
    return mentorTasksRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MentorTasksRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MentorTasksRemoteDataSource>(value),
    );
  }
}

String _$mentorTasksRemoteDataSourceHash() =>
    r'0ee157215c9bbf1ac72a7872d7186610ecc71956';

/// Presentation depends on the contract, not the implementation.

@ProviderFor(mentorTasksRepository)
final mentorTasksRepositoryProvider = MentorTasksRepositoryProvider._();

/// Presentation depends on the contract, not the implementation.

final class MentorTasksRepositoryProvider
    extends
        $FunctionalProvider<
          MentorTasksRepository,
          MentorTasksRepository,
          MentorTasksRepository
        >
    with $Provider<MentorTasksRepository> {
  /// Presentation depends on the contract, not the implementation.
  MentorTasksRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mentorTasksRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mentorTasksRepositoryHash();

  @$internal
  @override
  $ProviderElement<MentorTasksRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MentorTasksRepository create(Ref ref) {
    return mentorTasksRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MentorTasksRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MentorTasksRepository>(value),
    );
  }
}

String _$mentorTasksRepositoryHash() =>
    r'41eef605b6e947f8f467fcbf808ba655576bd996';
