import 'package:dio/dio.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/network/tolerant_parse.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_page.dart';

/// Runs a repository's [call], turning Dio's failures into [ApiException]s.
Future<T> internCall<T>(Future<T> Function() call) async {
  try {
    return await call();
  } on DioException catch (e) {
    throw ApiException.fromDioException(e);
  }
}

/// [internCall] for what the intern may not have: an item by its id, or a team
/// they work in. The backend answers 400 when it doesn't exist or belongs to
/// someone else.
Future<T> internItem<T>(Future<T> Function() call) async {
  try {
    return await internCall(call);
  } on ApiException catch (e) {
    if (e.statusCode != 400) rethrow;
    throw ApiException(
      message: e.message,
      statusCode: e.statusCode,
      kind: ApiErrorKind.notFound,
    );
  }
}

/// [internCall] for something the intern may not have at all: null when the
/// backend answers 400.
Future<T?> internCallOrNull<T>(Future<T> Function() call) async {
  try {
    return await internCall(call);
  } on ApiException catch (e) {
    if (e.statusCode == 400) return null;
    rethrow;
  }
}

/// A page out of `{data, pagination}`. A row that can't be read is left out
/// and reported as [what].
InternPage<T> internPage<T>(
  Map<String, dynamic> body,
  T Function(Map<String, dynamic> json) parse, {
  required String what,
}) {
  final info = PageIndexPaging.parse(
    body['pagination'] as Map<String, dynamic>?,
  );
  final rows = body['data'];
  return (
    items: parseEachOrReport(
      rows is List ? rows : const <dynamic>[],
      parse,
      what: what,
    ),
    hasNext: info.hasNext,
    count: info.count,
  );
}
