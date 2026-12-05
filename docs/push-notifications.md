# Push notifications

The app receives Firebase Cloud Messaging pushes. The backend decides what to send, when, and how often: see `docs/push-notifications.md` in mulearnbackend for the engine, caps and quiet hours. This page covers the app side.

## Turning it on

Push is off in any build without Firebase config, and the app works the same either way.

1. **Firebase project.** In the Firebase console, add two Android apps to the same project:
   - `org.mulearn.app.dev` (dev flavor)
   - `org.mulearn.app` (prod)
2. **Client config, per flavor.** Copy each app's values into its `.env` file:

   | Variable | Where to find it |
   |---|---|
   | `FIREBASE_API_KEY` | Web API key |
   | `FIREBASE_APP_ID` | App ID, `1:…:android:…` |
   | `FIREBASE_MESSAGING_SENDER_ID` | Sender ID |
   | `FIREBASE_PROJECT_ID` | Project ID |

   - `.env.dev` is committed: these values are client config, not secrets.
   - `.env.prod` is injected in CI.
   - After editing either file, run `dart run build_runner build`. Commit only `env.g.dart`; other generated files rewritten with different line endings stay unchanged.
3. **Backend.** Set `FIREBASE_CREDENTIALS` to the same project's service-account JSON, and run one `celery-beat` process.

There is no `google-services.json` and no Google Services Gradle plugin. `bootstrap` calls `Firebase.initializeApp` with the options from `FlavorConfig.firebaseOptions`.

### iOS

iOS is a separate Firebase app in the same project, and FCM reaches iPhones through Apple's push service (APNs). iOS builds use the bundle id `org.mulearn.app` for every flavor.

1. **Apple Developer.** Turn on Push Notifications for the App ID `org.mulearn.app`, and create an APNs key (Keys, Apple Push Notifications service). Apple lets you download the `.p8` file only once. Keep it in a password manager, never in this repo.
2. **Firebase.** Add an iOS app with bundle id `org.mulearn.app`. In Project settings → Cloud Messaging → Apple app configuration, upload the `.p8` key with its Key ID and the Team ID (`ZBXJU7MNW3`).
3. **Client config.** Copy two values from the iOS app's `GoogleService-Info.plist` into both `.env.dev` and `.env.prod`, then regenerate `env.g.dart` as above. Don't add the plist itself.

   | Variable | `GoogleService-Info.plist` key |
   |---|---|
   | `FIREBASE_IOS_API_KEY` | `API_KEY` |
   | `FIREBASE_IOS_APP_ID` | `GOOGLE_APP_ID`, `1:…:ios:…` |

   The sender id and project id are shared with Android.
4. **Build.** `Runner.entitlements` has `aps-environment` and `Info.plist` has the `remote-notification` background mode. With automatic signing, Xcode adds push to the provisioning profile, and an App Store export switches `aps-environment` to `production`. These are native changes, so ship them with `shorebird release ios`, not a patch.

Without the two iOS values, iOS has no Firebase and no pushes. An Android app id there only turns push off: 1.3.0 crashed at launch when iOS was given the Android one, and `firebaseOptionsFor` now refuses another platform's id.

## How it behaves

| When | What happens |
|---|---|
| Signed in, permission granted | The FCM token is registered (`POST /api/v1/push/devices/`) once per app start and again when FCM rotates it. |
| Permission not asked yet | Home's "Get set up" shows **Turn on notifications**. The system prompt appears only when the user taps it; the app never asks on first launch. |
| App in the foreground | Android: a push is shown as a local notification on the `mulearn_default` channel. iOS: the system shows the push itself (`setForegroundNotificationPresentationOptions`), because FCM's plugin owns the notification center there. |
| App in the background or closed | FCM shows the push itself (on Android, channel and icon set in `AndroidManifest.xml`). |
| A push is tapped | `PushOpenListener` opens its screen and reports the open (`POST /api/v1/push/opened/`), which feeds the backend's fatigue rule (details below). |
| Sign-out | The device is unregistered while the session is still valid, then the FCM token is deleted, so a shared phone never gets the previous account's pushes. |

How a tapped push opens its screen:
- Nudges and campaigns carry a `route` chosen by the server.
- Activity pushes carry the notification's type and entity, and open exactly where a tap in the notification feed would (`pushTarget` reuses `notificationTarget`).

The fatigue rule: unopened reminders make the backend send reminders less often.

Settings → **Notifications** shows:
- the phone's permission
- push on/off
- reminders on/off
- quiet hours
- which topics to hear about

These are stored server-side (`/api/v1/push/preferences/`), so they follow the account to a new phone.

## Code

- `lib/core/notifications/push/`
  - `push_messaging.dart`: `FirebasePushMessaging`, or `NoopPushMessaging` when there is no config
  - `push_controller.dart`: registration, permission, sign-out
  - `push_remote_datasource.dart`
  - `push_preferences.dart`
- `lib/app/widgets/push_open_listener.dart`: routes taps
- `lib/features/notifications/domain/push_target.dart`
- `lib/features/profile/presentation/providers/push_preferences_controller.dart`
- Tests:
  - `test/core/notifications/push/`
  - `test/features/notifications/domain/push_target_test.dart`

## Known follow-ups

- **Token API.** firebase_messaging 17 deprecates the token API (`getToken`, `onTokenRefresh`, `deleteToken`) in favour of `register()`/`onRegistered`, which uses Firebase Installation IDs for FCM direct send. The backend sends to registration tokens, so both sides should move together.
- **iOS dev flavor.** None exists: iOS builds use `org.mulearn.app` for every flavor, so `.env.dev` and `.env.prod` hold the same iOS values.
- **iOS token wait.** On iOS, `FirebasePushMessaging.token()` waits up to about 5 seconds for Apple's push token, because FCM can't issue its own before it. If Apple's token comes later, FCM's token refresh registers the device.
- **Time zone.** The device doesn't send its time zone yet. That needs an IANA-name source (for example `flutter_timezone`). The backend uses the user's saved setting, or `Asia/Kolkata`.
