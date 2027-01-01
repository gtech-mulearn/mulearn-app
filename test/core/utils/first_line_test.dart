import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/utils/first_line.dart';

void main() {
  test('takes the first line that has text', () {
    expect(
      firstLine('  \n Fixed the footer. \nThen the header.'),
      'Fixed the '
      'footer.',
    );
    expect(firstLine('One line'), 'One line');
    expect(firstLine(''), '');
    expect(firstLine(null), '');
  });

  test('cuts a long line, without a space before the dots', () {
    expect(firstLine('a' * 140), 'a' * 140);
    expect(firstLine('a' * 141), '${'a' * 140}…');
    expect(firstLine('one two three', max: 8), 'one two…');
    expect(firstLine('one two three', max: 7), 'one two…');
  });

  test('never cuts an emoji in half', () {
    expect(firstLine('ab🎉🎉', max: 3), 'ab🎉…');
    expect(firstLine('ab🎉', max: 3), 'ab🎉');
  });
}
