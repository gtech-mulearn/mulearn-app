// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leaderboard_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(leaderboardRemoteDataSource)
final leaderboardRemoteDataSourceProvider =
    LeaderboardRemoteDataSourceProvider._();

final class LeaderboardRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          LeaderboardRemoteDataSource,
          LeaderboardRemoteDataSource,
          LeaderboardRemoteDataSource
        >
    with $Provider<LeaderboardRemoteDataSource> {
  LeaderboardRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'leaderboardRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$leaderboardRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<LeaderboardRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  LeaderboardRemoteDataSource create(Ref ref) {
    return leaderboardRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LeaderboardRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LeaderboardRemoteDataSource>(value),
    );
  }
}

String _$leaderboardRemoteDataSourceHash() =>
    r'03015ce41184ae26aa03a5b644e9f4da39b21d32';

/// The leaderboard read model (rules.md §2). Presentation depends on the
/// [LeaderboardRepository] contract.

@ProviderFor(leaderboardRepository)
final leaderboardRepositoryProvider = LeaderboardRepositoryProvider._();

/// The leaderboard read model (rules.md §2). Presentation depends on the
/// [LeaderboardRepository] contract.

final class LeaderboardRepositoryProvider
    extends
        $FunctionalProvider<
          LeaderboardRepository,
          LeaderboardRepository,
          LeaderboardRepository
        >
    with $Provider<LeaderboardRepository> {
  /// The leaderboard read model (rules.md §2). Presentation depends on the
  /// [LeaderboardRepository] contract.
  LeaderboardRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'leaderboardRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$leaderboardRepositoryHash();

  @$internal
  @override
  $ProviderElement<LeaderboardRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  LeaderboardRepository create(Ref ref) {
    return leaderboardRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LeaderboardRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LeaderboardRepository>(value),
    );
  }
}

String _$leaderboardRepositoryHash() =>
    r'42a645283e1892408b8a1d014c9a9d1d645a0c6f';

/// The student board, all time or this month, page by page; with a
/// [search], only the students whose name or μID matches, each at their
/// rank on the whole board. Each is kept for a while once seen.

@ProviderFor(StudentBoard)
final studentBoardProvider = StudentBoardFamily._();

/// The student board, all time or this month, page by page; with a
/// [search], only the students whose name or μID matches, each at their
/// rank on the whole board. Each is kept for a while once seen.
final class StudentBoardProvider
    extends
        $AsyncNotifierProvider<
          StudentBoard,
          PagedState<StudentLeaderboardEntry>
        > {
  /// The student board, all time or this month, page by page; with a
  /// [search], only the students whose name or μID matches, each at their
  /// rank on the whole board. Each is kept for a while once seen.
  StudentBoardProvider._({
    required StudentBoardFamily super.from,
    required ({bool monthly, String search}) super.argument,
  }) : super(
         retry: noRetry,
         name: r'studentBoardProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$studentBoardHash();

  @override
  String toString() {
    return r'studentBoardProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  StudentBoard create() => StudentBoard();

  @override
  bool operator ==(Object other) {
    return other is StudentBoardProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$studentBoardHash() => r'c2c89367ddf7e1623c1852b48e9ef2d75c9fcba3';

/// The student board, all time or this month, page by page; with a
/// [search], only the students whose name or μID matches, each at their
/// rank on the whole board. Each is kept for a while once seen.

final class StudentBoardFamily extends $Family
    with
        $ClassFamilyOverride<
          StudentBoard,
          AsyncValue<PagedState<StudentLeaderboardEntry>>,
          PagedState<StudentLeaderboardEntry>,
          FutureOr<PagedState<StudentLeaderboardEntry>>,
          ({bool monthly, String search})
        > {
  StudentBoardFamily._()
    : super(
        retry: noRetry,
        name: r'studentBoardProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The student board, all time or this month, page by page; with a
  /// [search], only the students whose name or μID matches, each at their
  /// rank on the whole board. Each is kept for a while once seen.

  StudentBoardProvider call({required bool monthly, String search = ''}) =>
      StudentBoardProvider._(
        argument: (monthly: monthly, search: search),
        from: this,
      );

  @override
  String toString() => r'studentBoardProvider';
}

/// The student board, all time or this month, page by page; with a
/// [search], only the students whose name or μID matches, each at their
/// rank on the whole board. Each is kept for a while once seen.

abstract class _$StudentBoard
    extends $AsyncNotifier<PagedState<StudentLeaderboardEntry>> {
  late final _$args = ref.$arg as ({bool monthly, String search});
  bool get monthly => _$args.monthly;
  String get search => _$args.search;

  FutureOr<PagedState<StudentLeaderboardEntry>> build({
    required bool monthly,
    String search = '',
  });
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PagedState<StudentLeaderboardEntry>>,
              PagedState<StudentLeaderboardEntry>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PagedState<StudentLeaderboardEntry>>,
                PagedState<StudentLeaderboardEntry>
              >,
              AsyncValue<PagedState<StudentLeaderboardEntry>>,
              Object?,
              Object?
            >;
    return element.handleCreate(
      ref,
      () => build(monthly: _$args.monthly, search: _$args.search),
    );
  }
}

/// The college board, all time or this month, page by page; with a
/// [search], only the colleges whose name or code matches, each at its
/// rank on the whole board. Each is kept for a while once seen.

@ProviderFor(CollegeBoard)
final collegeBoardProvider = CollegeBoardFamily._();

/// The college board, all time or this month, page by page; with a
/// [search], only the colleges whose name or code matches, each at its
/// rank on the whole board. Each is kept for a while once seen.
final class CollegeBoardProvider
    extends
        $AsyncNotifierProvider<
          CollegeBoard,
          PagedState<CollegeLeaderboardEntry>
        > {
  /// The college board, all time or this month, page by page; with a
  /// [search], only the colleges whose name or code matches, each at its
  /// rank on the whole board. Each is kept for a while once seen.
  CollegeBoardProvider._({
    required CollegeBoardFamily super.from,
    required ({bool monthly, String search}) super.argument,
  }) : super(
         retry: noRetry,
         name: r'collegeBoardProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$collegeBoardHash();

  @override
  String toString() {
    return r'collegeBoardProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  CollegeBoard create() => CollegeBoard();

  @override
  bool operator ==(Object other) {
    return other is CollegeBoardProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$collegeBoardHash() => r'e99b8f0f13bfe64c25f4ab3bca97f2d8945ee719';

/// The college board, all time or this month, page by page; with a
/// [search], only the colleges whose name or code matches, each at its
/// rank on the whole board. Each is kept for a while once seen.

final class CollegeBoardFamily extends $Family
    with
        $ClassFamilyOverride<
          CollegeBoard,
          AsyncValue<PagedState<CollegeLeaderboardEntry>>,
          PagedState<CollegeLeaderboardEntry>,
          FutureOr<PagedState<CollegeLeaderboardEntry>>,
          ({bool monthly, String search})
        > {
  CollegeBoardFamily._()
    : super(
        retry: noRetry,
        name: r'collegeBoardProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The college board, all time or this month, page by page; with a
  /// [search], only the colleges whose name or code matches, each at its
  /// rank on the whole board. Each is kept for a while once seen.

  CollegeBoardProvider call({required bool monthly, String search = ''}) =>
      CollegeBoardProvider._(
        argument: (monthly: monthly, search: search),
        from: this,
      );

  @override
  String toString() => r'collegeBoardProvider';
}

/// The college board, all time or this month, page by page; with a
/// [search], only the colleges whose name or code matches, each at its
/// rank on the whole board. Each is kept for a while once seen.

abstract class _$CollegeBoard
    extends $AsyncNotifier<PagedState<CollegeLeaderboardEntry>> {
  late final _$args = ref.$arg as ({bool monthly, String search});
  bool get monthly => _$args.monthly;
  String get search => _$args.search;

  FutureOr<PagedState<CollegeLeaderboardEntry>> build({
    required bool monthly,
    String search = '',
  });
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PagedState<CollegeLeaderboardEntry>>,
              PagedState<CollegeLeaderboardEntry>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PagedState<CollegeLeaderboardEntry>>,
                PagedState<CollegeLeaderboardEntry>
              >,
              AsyncValue<PagedState<CollegeLeaderboardEntry>>,
              Object?,
              Object?
            >;
    return element.handleCreate(
      ref,
      () => build(monthly: _$args.monthly, search: _$args.search),
    );
  }
}
