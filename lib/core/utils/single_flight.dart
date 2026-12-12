/// One request at a time: a call while one is on its way shares it.
///
/// [reset] lets the next call start afresh (a list reloading page 1 drops
/// the page it was waiting for). The request left behind can't clear the
/// guard when it ends, so a later call still shares the newer request
/// instead of sending the same one twice.
final class SingleFlight {
  Future<void>? _current;

  /// The request on its way, if any.
  Future<void>? get current => _current;

  /// The request on its way, or [request]'s if none is.
  Future<void> run(Future<void> Function() request) {
    if (_current case final running?) return running;
    late final Future<void> started;
    started = request().whenComplete(() {
      if (identical(_current, started)) _current = null;
    });
    return _current = started;
  }

  /// Forgets the request on its way; the next [run] starts a new one.
  void reset() => _current = null;
}
