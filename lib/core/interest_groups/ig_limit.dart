/// How many interest groups the user may be in, and whether reaching a higher
/// level would raise that.
typedef IgAllowance = ({int limit, bool moreAtLevel5});

/// What the server's `user-profile` allows. It sends `max_interest_groups`
/// (3, or 6 from Level 5; `utils/ig_limits.py`) and enforces it on join. A
/// server without the field allows everyone 3 and unlocks nothing, so the app
/// follows whichever server it is talking to.
IgAllowance igAllowance(Map<String, dynamic> profile) {
  final sent = profile['max_interest_groups'];
  if (sent is! num) return (limit: 3, moreAtLevel5: false);
  return (limit: sent.toInt(), moreAtLevel5: sent < 6);
}

/// What a user at the cap is told when they try to join another group.
String igCapMessage({required int joined, required IgAllowance allowance}) {
  final limit = allowance.limit;
  // Over the limit happens when it was lowered or set by an admin.
  final over = joined > limit;
  final have = over
      ? "You're in $joined groups and your limit is $limit."
      : "You're in $joined of $limit groups.";
  final leave = over ? 'leave ${joined - limit + 1}' : 'leave one';
  final next = allowance.moreAtLevel5
      ? 'Reach Level 5 to join up to 6, or $leave to join another.'
      : '${leave[0].toUpperCase()}${leave.substring(1)} to join another.';
  return '$have $next';
}
