/// The reset code in what was pasted: the `token` of a reset link (the email
/// carries a button linking to `/reset-password?token=…`), otherwise the
/// text itself, trimmed.
String resetTokenFrom(String pasted) {
  final text = pasted.trim();
  final token = Uri.tryParse(text)?.queryParameters['token']?.trim();
  return token == null || token.isEmpty ? text : token;
}
