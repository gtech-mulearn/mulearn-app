/// The backend counts a text's length in Unicode code points (Python's
/// `len`), after trimming it. A text field's limit counts what people see
/// as one character, and some emoji are made of several code points, so a
/// text can fit the field and still be too long for the backend. Null when
/// [value] fits in [max].
String? tooLongError(String? value, int max) =>
    (value ?? '').trim().runes.length > max
    ? 'Too long. Some emoji count as 2 or more of the $max characters.'
    : null;
