import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:mulearn_app/core/notifications/push/push_messaging.dart';

class _Messaging extends Mock implements FirebaseMessaging {}

class _Local extends Mock implements FlutterLocalNotificationsPlugin {}

/// iOS issues an FCM token only after Apple's push token arrived; asking
/// earlier throws `apns-token-not-set`, so the device never registered.
void main() {
  late _Messaging messaging;

  setUp(() => messaging = _Messaging());

  FirebasePushMessaging push({required bool apple}) => FirebasePushMessaging(
    messaging: messaging,
    local: _Local(),
    apple: apple,
    apnsWait: Duration.zero,
  );

  test('iOS waits for the APNs token, then returns the FCM token', () async {
    final apns = ['', '', 'apns'];
    var checks = 0;
    when(() => messaging.getAPNSToken()).thenAnswer((_) async {
      final value = apns[checks++];
      return value.isEmpty ? null : value;
    });
    // ignore: deprecated_member_use -- the app keeps the token API.
    when(() => messaging.getToken()).thenAnswer((_) async => 'fcm');

    expect(await push(apple: true).token(), 'fcm');
    expect(checks, 3);
  });

  test('iOS gives up without the APNs token and never asks FCM', () async {
    when(() => messaging.getAPNSToken()).thenAnswer((_) async => null);

    expect(await push(apple: true).token(), isNull);
    verify(() => messaging.getAPNSToken()).called(10);
    // ignore: deprecated_member_use -- the app keeps the token API.
    verifyNever(() => messaging.getToken());
  });

  test('Android asks FCM directly', () async {
    // ignore: deprecated_member_use -- the app keeps the token API.
    when(() => messaging.getToken()).thenAnswer((_) async => 'fcm');

    expect(await push(apple: false).token(), 'fcm');
    verifyNever(() => messaging.getAPNSToken());
  });
}
