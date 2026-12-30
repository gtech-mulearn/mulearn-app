/// How a day stands in the calendar of timesheets.
enum TimesheetDayState {
  logged,

  /// Not logged, and still can be.
  open,

  /// A working day that wasn't logged in time.
  missed,

  /// Nothing to log: a weekend, a day to come, or one before the internship.
  none,
}
