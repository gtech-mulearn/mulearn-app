import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mulearn_app/core/network/api_exception.dart';

/// For the page or the row of an item that someone else can delete.
extension MissingItem on AsyncValue<Object?> {
  /// The backend says there is no such item (any more), also when an earlier
  /// value is still held.
  bool get isMissing => switch (error) {
    ApiException(kind: ApiErrorKind.notFound) => true,
    _ => false,
  };
}
