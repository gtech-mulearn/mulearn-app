import 'dart:math' as math;

import 'package:dio/dio.dart';

import 'fake_http_adapter.dart';

/// The search fields of the student boards (`boards.py`: name or μID).
const studentSearchFields = ['full_name', 'muid'];

/// The search fields of the college boards (`boards.py`: title or code).
const collegeSearchFields = ['title', 'code'];

/// A leaderboard route that answers like the backend
/// (`api/leaderboard/leaderboard_view.py`, `boards.py`, checked against
/// production 2026-12-22): [rows] are the whole board in order. With no
/// `pageIndex`, `perPage` or `search` it sends the plain top 20; with any of
/// them, `{data, pagination}`, each row with its `rank` on the whole board
/// before the search (`perPage` defaults to 10), and a page past the end
/// answers with the last page.
FakeResponse Function(RequestOptions) fakeBoard(
  List<Map<String, Object?>> rows, {
  required List<String> searchFields,
}) => (options) {
  final query = options.queryParameters;
  const pageKeys = ['pageIndex', 'perPage', 'search'];
  if (!pageKeys.any(query.containsKey)) {
    return FakeResponse(200, boardEnvelope(rows.take(20).toList()));
  }
  int number(String key, int fallback) =>
      int.tryParse('${query[key] ?? ''}') ?? fallback;
  final perPage = math.max(1, number('perPage', 10));
  final search = '${query['search'] ?? ''}'.toLowerCase();
  final ranked = [
    for (var i = 0; i < rows.length; i++) {...rows[i], 'rank': i + 1},
  ];
  final matches = search.isEmpty
      ? ranked
      : [
          for (final row in ranked)
            if (searchFields.any(
              (f) => '${row[f] ?? ''}'.toLowerCase().contains(search),
            ))
              row,
        ];
  final totalPages = math.max(1, (matches.length / perPage).ceil());
  final page = number('pageIndex', 1).clamp(1, totalPages);
  final hasNext = page < totalPages;
  return FakeResponse(
    200,
    boardEnvelope({
      'data': matches.skip((page - 1) * perPage).take(perPage).toList(),
      'pagination': {
        'count': matches.length,
        'totalPages': totalPages,
        'isNext': hasNext,
        'isPrev': page > 1,
        'nextPage': hasNext ? page + 1 : null,
      },
    }),
  );
};

/// [response] in the backend's success envelope.
Map<String, Object?> boardEnvelope(Object response) => {
  'hasError': false,
  'statusCode': 200,
  'message': {'general': <String>[]},
  'response': response,
};

/// [count] students, the best first, each with [karmaOf] their place
/// (1-based): `Student 1` … with muid `student-1@mulearn` ….
List<Map<String, Object?>> fakeStudents(
  int count, {
  int Function(int place)? karmaOf,
}) => [
  for (var place = 1; place <= count; place++)
    {
      'muid': 'student-$place@mulearn',
      'full_name': 'Student $place',
      'total_karma': karmaOf?.call(place) ?? (count - place + 1) * 100,
      'institution': 'College ${place % 3}',
      'profile_pic': null,
    },
];
