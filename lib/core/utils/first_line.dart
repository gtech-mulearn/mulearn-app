/// The first line of [text], cut to [max] characters: a longer text's part
/// in a row.
String firstLine(String? text, {int max = 140}) {
  final line = (text ?? '').trim().split('\n').first.trim();
  // Whole characters: half an emoji would show as a broken one.
  final letters = line.runes;
  return letters.length <= max
      ? line
      : '${String.fromCharCodes(letters.take(max)).trimRight()}…';
}
