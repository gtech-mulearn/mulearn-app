import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fake_http_adapter.dart';
import 'fake_leaderboard.dart';

Map<String, dynamic> _reply(
  FakeResponse Function(RequestOptions) board, [
  Map<String, dynamic> query = const {},
]) {
  final body = board(RequestOptions(queryParameters: query)).body! as Map;
  return body['response'] as Map<String, dynamic>;
}

void main() {
  final board = fakeBoard(fakeStudents(45), searchFields: studentSearchFields);

  test('without page parameters it sends the plain top 20', () {
    final body = board(RequestOptions()).body! as Map;
    final rows = body['response'] as List;

    expect(rows, hasLength(20));
    expect((rows.first as Map).containsKey('rank'), isFalse);
  });

  test('a page carries whole-board ranks and says whether more follow', () {
    final page = _reply(board, {'pageIndex': 3, 'perPage': 20});
    final rows = (page['data'] as List).cast<Map<String, dynamic>>();

    expect(rows.map((r) => r['rank']), [41, 42, 43, 44, 45]);
    expect(page['pagination'], containsPair('isNext', false));
    expect(
      _reply(board, {'pageIndex': 1, 'perPage': 20})['pagination'],
      containsPair('nextPage', 2),
    );
  });

  test('a search keeps each rank from the whole board', () {
    final page = _reply(board, {'search': 'student 37'});
    final rows = (page['data'] as List).cast<Map<String, dynamic>>();

    expect(rows.single['rank'], 37);
    expect(rows.single['muid'], 'student-37@mulearn');
  });

  test('a page past the end answers with the last page', () {
    final page = _reply(board, {'pageIndex': 99, 'perPage': 20});

    expect((page['data'] as List).first, containsPair('rank', 41));
  });

  test('college boards search the title and the code', () {
    final colleges = fakeBoard([
      {'id': 'c1', 'code': 'CET', 'title': 'College of Engineering'},
      {'id': 'c2', 'code': 'MEC', 'title': 'Model Engineering College'},
    ], searchFields: collegeSearchFields);

    final rows = (_reply(colleges, {'search': 'cet'})['data'] as List)
        .cast<Map<String, dynamic>>();
    expect(rows.single['id'], 'c1');
  });
}
