# CI/CD

How μLearn's Android and iOS apps are checked, built, signed and released.
Everything runs on GitHub Actions; the files live in [.github/](../.github/).
Store uploads stay manual: the `.aab` to Play Console, the `.ipa` to App Store
Connect.

- [Architecture](#architecture)
- [Branch strategy](#branch-strategy)
- [Channels at a glance](#channels-at-a-glance)
- [Development builds (staging)](#development-builds-staging)
- [Stable builds (master)](#stable-builds-master)
- [Nightly builds](#nightly-builds)
- [Creating a release](#creating-a-release)
- [iOS release](#ios-release)
- [Release notes](#release-notes)
- [Versioning](#versioning)
- [Secrets and repository settings](#secrets-and-repository-settings)
- [Downloading and installing APKs](#downloading-and-installing-apks)
- [Troubleshooting](#troubleshooting)
- [Reproducing a build locally](#reproducing-a-build-locally)
- [Rotating signing credentials](#rotating-signing-credentials)

---

## Architecture

One reusable workflow does the real work; small caller workflows decide
*when* it runs and *what happens to the result*.

```
                      ┌──────────────────────── android-build.yml (reusable) ───────────────────────┐
ci.yml           ───► │  validate: format · analyze · test  ──►  build: APK (+AAB) · upload artifact │
build-dev.yml    ───► │                                            │                                 │
nightly.yml      ───► │  (build only starts when validate passed)  └─ signing from the job's         │
build-stable.yml ───► │                                               GitHub environment             │
release.yml      ───► └─────────────────────────────────────────────────────────────────────────────┘
                              build-dev.yml ──► publish: rolling `dev-latest` pre-release
                              release.yml   ──► check-tag (before) · publish: GitHub Release (after)

release.yml / release-ios.yml ──► ios-build.yml (reusable, Xcode runner): signed .ipa
                                  + Shorebird iOS release ──► publish-ios: added to the GitHub Release
```

| File | Purpose |
|---|---|
| [`workflows/android-build.yml`](../.github/workflows/android-build.yml) | Reusable: pins Flutter 3.47.9 + JDK 21, validates, builds, uploads. The only place the toolchain is pinned. |
| [`workflows/ci.yml`](../.github/workflows/ci.yml) | Pull requests (any base) and feature-branch pushes. |
| [`workflows/build-dev.yml`](../.github/workflows/build-dev.yml) | Push to `staging`, or manual. |
| [`workflows/nightly.yml`](../.github/workflows/nightly.yml) | 20:30 UTC daily, builds `staging` if it moved. |
| [`workflows/build-stable.yml`](../.github/workflows/build-stable.yml) | Push to `master`, or manual. |
| [`workflows/release.yml`](../.github/workflows/release.yml) | Push of a `vX.Y.Z` tag on `master`: Android and iOS. |
| [`workflows/ios-build.yml`](../.github/workflows/ios-build.yml) | Reusable: pins Xcode 27.2, signs and checks the App Store `.ipa`, registers the Shorebird iOS release. |
| [`workflows/release-ios.yml`](../.github/workflows/release-ios.yml) | Manual, from a release tag: reruns only the iOS half. |
| [`workflows/patch-ios.yml`](../.github/workflows/patch-ios.yml) | Manual: builds an iOS Shorebird patch from `master` for a release built by CI and sends it to `staging`. |
| [`workflows/patch.yml`](../.github/workflows/patch.yml) | Manual: builds an Android [Shorebird patch](#over-the-air-updates-shorebird) from `master` and sends it to `staging`. |
| [`workflows/patch-control.yml`](../.github/workflows/patch-control.yml) | Manual: promotes a patch to all users, or rolls it back (Android, iOS or both). |
| [`workflows/triage.yml`](../.github/workflows/triage.yml) | Adds new issues/PRs to the Delivery board (unrelated to builds). Skips runs for PRs from forks and runs Dependabot starts, which can't read its token. |
| [`workflows/leaderboard.yml`](../.github/workflows/leaderboard.yml) | Daily, on every push to `dev`, or manual: redraws the README's contributor leaderboard and force-pushes it to the generated `leaderboard` branch (unrelated to builds). |
| [`scripts/version.sh`](../.github/scripts/version.sh) | versionName, versionCode and artifact name per channel. |
| [`scripts/format_check.sh`](../.github/scripts/format_check.sh) | `dart format` gate (changed files) / report (whole repo). |
| [`scripts/setup_signing.sh`](../.github/scripts/setup_signing.sh) | Writes `android/key.properties` + keystore from the environment. |
| [`scripts/check_release_tag.sh`](../.github/scripts/check_release_tag.sh) | Refuses bad release tags before anything is built. |
| [`scripts/release_notes.sh`](../.github/scripts/release_notes.sh) | Categorised notes from commits since the previous tag. |
| [`scripts/check_icon_font.sh`](../.github/scripts/check_icon_font.sh) | Fails a PR build whose Lucide icon font differs from the store release's (`icon-font/lucide-release.txt`), which a patch on a release built before Flutter 3.50.2 can't change. |
| [`scripts/check_patch_request.sh`](../.github/scripts/check_patch_request.sh) | Refuses a bad release version, or a patch from any branch but `master`. |
| [`scripts/patch_ios.sh`](../.github/scripts/patch_ios.sh) | Dry-runs or publishes an iOS patch with the release's Xcode (on a Mac, or from `patch-ios.yml`). |
| [`scripts/ios_release_record.sh`](../.github/scripts/ios_release_record.sh) | How an iOS release was built (Xcode, path length), from `ios/shorebird_releases.txt` or the GitHub Release. |
| [`scripts/setup_ios_signing.sh`](../.github/scripts/setup_ios_signing.sh) | Checks the iOS certificate and profile, loads them into a temporary keychain, removes them after. |
| [`scripts/check_ipa.sh`](../.github/scripts/check_ipa.sh) | Refuses an `.ipa` with the wrong version, signature or entitlements. |
| [`scripts/attach_ios_release.sh`](../.github/scripts/attach_ios_release.sh) | Adds the `.ipa`, its checksum and an iOS section to a tag's GitHub Release. |
| [`scripts/patch_control.sh`](../.github/scripts/patch_control.sh) | Promotes or rolls back a patch; checks both stores before changing either. |
| [`scripts/leaderboard.py`](../.github/scripts/leaderboard.py) | Contributor leaderboard SVGs (light and dark): merged PRs into `dev`, then commits. |
| [`dependabot.yml`](../.github/dependabot.yml) | Monthly PR into `dev` bumping the SHA-pinned actions. |

Security baseline: every third-party action is pinned to a full commit SHA;
every workflow defaults to `contents: read` and only the publish jobs get
`contents: write`; signing secrets exist only in GitHub *environments*, and
`ci.yml` (pull requests, including forks) never receives any; the keystore is
written to `$RUNNER_TEMP`, outside the workspace, and removed after the build;
the iOS certificate goes into a temporary keychain that is deleted after the
build, and iOS patches never load it.

## Branch strategy

```
feature/*  ──PR──►  dev  ──PR──►  staging  ──PR──►  master  ──tag vX.Y.Z──►  GitHub Release
                   (no builds)       │                 │
                                     ├ dev build       └ stable build (signed, artifact only)
                                     │   + dev-latest
                                     └ nightly
```

- **`dev`** — default branch and integration branch. PRs into it are
  validated (format, analyze, test) and get an unsigned build check that
  nothing is published from (see [the icon font](#the-icon-font)).
- **`staging`** — QA. Every merge produces a dev-flavor build (artifact +
  `dev-latest`), and the nightly builds it.
- **`master`** — always production-ready. Every merge produces a signed stable
  APK; nothing is published until someone tags it.
- **Hotfix** — branch from `master`, PR into `master`, release, then bring the
  fix back with PRs `master → staging → dev` (or cherry-pick into `dev`).

Commit messages follow Conventional Commits (`feat(scope): …`, `fix: …` —
[rules.md §7](rules.md)); release notes are built from them.

## Channels at a glance

| | CI | Dev | Nightly | Stable | Release |
|---|---|---|---|---|---|
| Trigger | PR (any base); push to other branches | push to `staging`; manual | 20:30 UTC if `staging` moved; manual | push to `master`; manual | push tag `vX.Y.Z` on `master` |
| Flavor / app ID | dev | dev — `org.mulearn.app.dev` | dev — `org.mulearn.app.dev` | prod — `org.mulearn.app` | prod — `org.mulearn.app` |
| Signing | debug (none) | Development test key | Development test key | **Production key (required)** | **Production key (required)** |
| versionName | `1.0.0-ci.84` | `1.0.0-dev.84` | `1.0.0-nightly.20261115` | `1.0.0-stable.5af882d` | `1.0.0` |
| versionCode | commit count | commit count | commit count | pubspec `+N` | pubspec `+N` |
| Output | nothing (build check on PRs) | `mulearn-dev-1.0.0-84.apk` | `mulearn-nightly-1.0.0-20261115-5af882d.apk` | `mulearn-stable-1.0.0-1.apk` | `mulearn-1.0.0.apk`, `.aab`, `SHA256SUMS.txt` |
| Kept | — | 14 days + `dev-latest` | 14 days | 30 days | GitHub Release (forever) + 30-day artifact |
| GitHub Release | no | rolling `dev-latest` **pre-release** | no | no | yes |

The dev flavor has its own application ID, so Mulearn Dev and Mulearn install
side by side.

## Development builds (staging)

Every push to `staging` (normally a merged `dev → staging` PR):

1. validate — format report, `flutter analyze`, `flutter test`;
2. build the dev-flavor release APK, signed with the Development test key;
3. upload `mulearn-dev-<version>-<build>.apk` as a workflow artifact (14 days);
4. recreate the **`dev-latest`** pre-release with that APK. Testers bookmark
   <https://github.com/gtech-mulearn/mulearn-app/releases/tag/dev-latest>.

The run summary and the `dev-latest` notes list the branch, commit,
versionName, versionCode, build time (UTC) and APK SHA-256.

**Manual dev build of any branch** (e.g. a feature branch for QA): Actions →
*Dev build* → *Run workflow* → pick the branch. It uploads an artifact only;
`dev-latest` is refreshed by pushes to `staging` alone.

## Stable builds (master)

Every push to `master`: validate, then build the prod-flavor APK signed with
the **production key** and upload `mulearn-stable-<version>-<build>.apk`
(30 days). No GitHub Release is created. The build job runs in the
`Production` environment, so it waits for a reviewer's approval (see
[repository settings](#repository-settings)), then fails outright if the
signing values are missing — a stable APK is never debug-signed.

## Nightly builds

At **20:30 UTC (02:00 IST)** every day, `nightly.yml`:

1. resolves the current head of `staging` — and **fails with an error** if
   `staging` doesn't exist;
2. **skips the night** when that commit already has an unexpired nightly
   artifact (staging hasn't moved). A failed night leaves no artifact, so the
   next night tries again;
3. otherwise validates and builds that exact commit (dev flavor, test key) and
   uploads `mulearn-nightly-<version>-<yyyymmdd>-<sha>.apk`, kept 14 days.

The versionName is `<version>-nightly.<yyyymmdd>`, so a nightly is
distinguishable from staging-push or manual dev builds both by file name and
in the app's version. No release is created. Run one on demand with Actions →
*Nightly build* → *Run workflow* (tick *force* to rebuild an unchanged
commit).

GitHub runs schedules from the default branch (`dev`), so the copy of
`nightly.yml` on `dev` is the one that counts. GitHub also pauses schedules in
public repositories after 60 days without activity; re-enable from the
Actions tab.

## Creating a release

Releases are cut **only** from `master`, **only** by pushing a tag.

1. **Bump the version** in `pubspec.yaml`, in a PR into `dev`:

   ```yaml
   version: 1.1.0+2   # MAJOR.MINOR.PATCH+BUILD
   ```

   - MAJOR for breaking changes, MINOR for features, PATCH for fixes.
   - BUILD is the Android versionCode. It must be **greater** than the last
     release's — the release workflow refuses it otherwise.

   ```bash
   git switch dev && git pull --ff-only
   git switch -c chore/release-1.1.0
   # edit pubspec.yaml → version: 1.1.0+2
   git commit -am "chore(release): 1.1.0"
   git push -u origin chore/release-1.1.0
   gh pr create --base dev --title "chore(release): 1.1.0" --body "Version bump for v1.1.0"
   ```

2. **Promote `dev` → `staging`**, let QA test the `dev-latest` build, then
   **promote `staging` → `master`**:

   ```bash
   gh pr create --base staging --head dev     --title "Staging: 1.1.0"
   # …QA on dev-latest…
   gh pr create --base master  --head staging --title "Release 1.1.0"
   ```

   Merge each after CI passes (and review, per branch protection).

3. **Tag the merged commit on `master` and push the tag:**

   ```bash
   git switch master
   git pull --ff-only
   grep '^version:' pubspec.yaml          # must show 1.1.0+<build>
   git tag -a v1.1.0 -m "μLearn 1.1.0"
   git push origin v1.1.0
   ```

4. **Approve** the `Production` deployment when the run asks for it
   (Actions → *Release* → *Review deployments*).

`release.yml` then:

- checks the tag is `vMAJOR.MINOR.PATCH`, equals the pubspec version, points
  at a commit on `master`, and that version and build number both exceed the
  previous release tag's;
- validates the tagged commit (analyze, test, format report);
- builds the signed prod APK and AAB with `shorebird release`, which also
  creates the Shorebird release for that version (see
  [Over-the-air updates](#over-the-air-updates-shorebird));
- at the same time, builds the signed App Store `.ipa` on GitHub's Xcode
  runner with `shorebird release ios`, which creates the iOS Shorebird
  release (see [iOS release](#ios-release));
- creates the GitHub Release **μLearn 1.1.0** for the tag, with notes and
  `mulearn-1.1.0.apk`, `mulearn-1.1.0.aab`, `SHA256SUMS.txt` attached;
- then adds `mulearn-1.1.0.ipa` and `ios-release.txt` to it, with an iOS
  section in the notes. The Android release never waits for iOS: if the iOS
  job fails, fix the cause and rerun it with *Release (iOS)*.

The run asks for the `Production` approval twice, once per platform.

**If the release run fails before publishing**, fix the cause, get it onto
`master`, then move the tag:

```bash
git push origin :refs/tags/v1.1.0   # delete the remote tag
git tag -d v1.1.0
# …fix merged to master, pull…
git tag -a v1.1.0 -m "μLearn 1.1.0"
git push origin v1.1.0
```

**Once a release is published, never reuse its tag or build number** —
installed copies already carry that versionCode. Ship a new patch version
instead.

## iOS release

`release.yml`'s **iOS** job ([`ios-build.yml`](../.github/workflows/ios-build.yml))
starts only after **iOS check** (format report, analyze and test of the tagged
commit) passed, because a Shorebird release can't be made twice for one
version. Then it:

1. selects Xcode 27.2 on the `xcode-27` runner (`XCODE_VERSION` in the
   workflow; change it only together with a new release);
2. loads the CI distribution certificate into a temporary keychain and
   installs the **muLearn App Store** profile
   ([`setup_ios_signing.sh`](../.github/scripts/setup_ios_signing.sh)). It
   checks the profile first (team, bundle id, App Store type, production push,
   Sign in with Apple, the certificate is in it) and **warns 30 days before
   the certificate or profile expires**; past expiry it fails;
3. runs `shorebird release ios --export-options-plist=ios/ExportOptions.plist`
   (prod), which builds, signs and exports the `.ipa` and registers the
   Shorebird release;
4. checks the signed `.ipa` ([`check_ipa.sh`](../.github/scripts/check_ipa.sh)):
   bundle id, version, build number, an intact Apple Distribution signature
   (`codesign --verify --deep --strict`), production push and Sign in with
   Apple;
5. removes the keychain and profile, and hands `mulearn-X.Y.Z.ipa` plus
   `ios-release.txt` (the release's Xcode and checkout path length, which
   iOS patches need) to the GitHub Release.

Then, by hand:

1. Download `mulearn-X.Y.Z.ipa` from the GitHub Release and upload it with
   [Transporter](https://apps.apple.com/app/transporter/id1450874784), signed
   in with the foundation's Apple account. Upload **that exact file**: patches
   apply only to the build Shorebird registered.
2. In App Store Connect: **Apps → μLearn → iOS App → +**, version `X.Y.Z`.
   Screenshots, description, keywords, review notes and the demo account
   carry over. Write **What's New**, pick build `N` once it has processed,
   then **Add for Review → Submit**.

**Rerunning only iOS** (*Release (iOS)*, [`release-ios.yml`](../.github/workflows/release-ios.yml)):
Actions → *Release (iOS)* → *Run workflow* → *Use workflow from* → **Tags** →
`vX.Y.Z`. It needs the tag's GitHub Release to exist, and works only for tags
made after the workflow was added. If the failed run already printed
`Published Release`, Shorebird refuses a second iOS release for that version:
ship a new version instead, raising **both** the patch version and the build
number (e.g. `1.4.0+11` → `1.4.1+12`, tag `v1.4.1`). A tag must match
`pubspec.yaml`, and a published tag is never reused.

**Building on a Mac instead** (releases up to 1.3.3 were): the Release
configuration signs manually with the **muLearn App Store** profile, so the Mac
needs a distribution certificate that is in that profile, and the profile
installed. Then run the same `shorebird release ios` command and add the
release's line to [`ios/shorebird_releases.txt`](../ios/shorebird_releases.txt).
Debug builds still sign automatically, so `flutter run` on a device is
unchanged; `flutter run --release` on a device no longer works (an App Store
profile doesn't install on devices).

## Over-the-air updates (Shorebird)

Release builds are made with [Shorebird](https://shorebird.dev), so a fix
in Dart code (and, on newer releases, Flutter assets) can reach installed apps
without a store review. The app ids are
in `shorebird.yaml` (not secret).

- **What a patch can change.** Dart code, on every release. On releases built
  with Flutter 3.50.2 or newer, also the Flutter assets: images, JSON and
  other files from `pubspec.yaml` or packages, icon fonts, and fonts already in
  the release. `shorebird patch` adds the changed ones by itself, within the
  `assets:` limits in `shorebird.yaml`
  ([asset support](https://docs.shorebird.dev/code-push/assets/)). Releases
  built before that take Dart code only. CI builds every release with
  `FLUTTER_VERSION` in `android-build.yml` and `ios-build.yml` (3.47.9 so
  far), so every release to date is one, and so is each new one until that
  is raised. To tell which Flutter a release used, read `FLUTTER_VERSION` at
  its tag.
- **Always a new store release:** native code (`android/`, `ios/`), new native
  plugins, launcher icons and splash screens, a new font family or weight, and
  the Flutter version. Never use a patch to change what the app is for, or
  anything the store listings, Terms or privacy answers describe.
- **Shorebird CLI 1.6.159 or newer.** 1.6.157 and older reject
  `shorebird.yaml`'s `assets:` key; 1.6.158 ignores its limits. CI installs the latest on every run; on a Mac, run
  `shorebird upgrade` (`patch_ios.sh` checks the version).
- **Android:** `release.yml` creates the Shorebird release. It happens once per
  version: if a run fails **after** `Published Release` appears in its log,
  don't re-run it. Bump the build number and the patch version instead.
- **iOS:** `release.yml` creates the Shorebird release too, the same way
  (see [iOS release](#ios-release)). A patch must be built with the Xcode its
  release used, from a checkout path of the same length. Releases built by CI
  are therefore patched by CI (*Patch (iOS)*); releases built on a Mac, listed
  in [`ios/shorebird_releases.txt`](../ios/shorebird_releases.txt), from that
  Mac's folder.
- **Free plan:** 5,000 patch installs a month.

### Publishing a patch

A patch belongs to one release on one store. Patch **both stores with the same
commit**, one patch each, so their patch numbers stay equal. Releases in use:

| Store | Release | Shorebird app |
|---|---|---|
| Google Play | `1.4.0+11` | `prod` flavor |
| App Store | `1.4.0+11` (built by CI) | default (iOS has no flavors) |

Both stores get the same version and build number. Until most installs have
1.4.0, a fix that matters to everyone is also patched onto `1.3.3+10` (built on
a Mac for the App Store), the same way.

1. **Merge the fix to `master`** through the usual `dev` → `staging` → `master`
   flow. Take only what you mean to ship: if `dev` also holds unfinished or
   native work, cherry-pick your commits onto a branch from `staging`.
2. **Dry run both.** Nothing is uploaded.
   - Android: Actions → *Patch (Android)* → *Run workflow* → branch `master`,
     the Play release, *dry-run* ticked.
   - iOS, for a release built by CI: Actions → *Patch (iOS)* → *Run
     workflow* → branch `master`, the App Store release, *dry-run* ticked.
   - iOS, for a release built on a Mac: on that Mac, from the same commit:

     ```bash
     bash .github/scripts/patch_ios.sh 1.3.3+10
     ```

   If Shorebird reports **native changes** or **asset changes**, stop: that
   work needs a store release. Don't force it with an `--allow-…-diffs` flag:
   it only hides the warning, and the patch ships without those files. On a
   release built with Flutter 3.50.2 or newer, changed Flutter assets raise no
   warning: the dry run lists them (`Assets: N changed`), so check that each
   one is a change you meant. The warning there means files no patch carries,
   such as launcher icons and splash screens. On iOS a native change can also be a **false alarm from
   the build setup**, so check first that:
   - Xcode and the folder path length match the release's record (the
     script checks both; `ios_release_record.sh` prints it). A different path
     shows up as one number changed inside a library such as `GTMAppAuth`;
   - `pod --version` matches the `COCOAPODS:` line in `ios/Podfile.lock`
     (`patch_ios.sh` checks it; the CI jobs install that version).
3. **Publish both to the `staging` track.** No user gets them yet. Run the
   workflows again with *dry-run* unticked, or, for a Mac-built iOS release,
   on the Mac:

   ```bash
   bash .github/scripts/patch_ios.sh 1.3.3+10 --publish
   ```

   Both should report the same patch number. If one fails, first look in its
   log for a published patch number: a failure after the upload (e.g. the
   `pubspec.lock` check) can leave the patch on `staging` anyway. Retry only if
   nothing was published; otherwise publish the other platform's patch so the
   numbers stay equal. Fix the cause before publishing anything else.
4. **Test it.** Store and TestFlight installs only get `stable`, so use a Mac
   with the device connected:

   ```bash
   shorebird preview --track=staging
   ```

   Pick the app and release. Open it, wait for the download, close it fully and
   open it again: the second launch runs the patch.

   - **Android:** a phone or an emulator. It **uninstalls the installed app
     first**, with its data.
   - **iOS:** not possible for releases signed for the App Store, which is
     every release from 1.3.3 on: `shorebird preview` installs the release's
     archive, and an App Store profile doesn't install on devices
     ([preview docs](https://docs.shorebird.dev/code-push/preview/#ios-signing)).
     The patch is the same Dart code as Android's, so test it there, then
     check it on an App Store or TestFlight install after promoting.
5. **Promote both**: Actions → *Patch (promote or roll back)* → `promote`, the
   patch number, and both release versions.

**A bad patch:** run the same workflow with `rollback`. Installs drop the patch
at their next check. Then fix, and publish a new patch.

Both patch workflows run in the `Production` environment and only from
`master`. Android needs the release key and `SHOREBIRD_TOKEN`; iOS needs only
`SHOREBIRD_TOKEN` (a patch isn't signed).

### The icon font

This only matters for patches to releases built before Flutter 3.50.2, which
so far is every release (see `FLUTTER_VERSION` above). Newer releases take the
rebuilt font in the patch, so once no patch goes to an older release any more,
remove the check, all of it at once: the `check-icon-font` input in
`android-build.yml` and the `check-icon-font: true` that `ci.yml` passes to it
(a reusable workflow refuses an input it doesn't declare, so CI would fail
before any job runs), the "Check the icon font matches the store release" and
"Test the icon font check" steps in `android-build.yml` (its tests are the
only `test_*.py`, and `unittest discover` fails when it finds none),
`check_icon_font.sh`, `icon_font_glyphs.py`, `test_icon_font.py` and
`.github/icon-font/`.

Release builds keep only the Lucide icons the code can reach, and a patch to
a release built before Flutter 3.50.2 can't change that font: Shorebird
refuses a patch whose font differs from the release's ("Your app contains
asset changes … lucide.ttf"). That happens
without any new icon name in the code. A widget's default icon, or a screen
that nothing opened at release time, joins the font as soon as something uses
it; an icon whose last use goes away leaves it.

So every PR build runs `check_icon_font.sh`, which compares the APK's font
with [`.github/icon-font/lucide-release.txt`](../.github/icon-font/lucide-release.txt),
the glyphs of the store release that patches apply to. A failure names each
icon added or removed. For a patch, use an icon the release has, or keep a use
of one it would lose. Flavors reach the same code, so the dev-flavor build
checks the prod font too. The check and its font reader are tested by
`.github/scripts/test_icon_font.py`, which the Validate job runs.

After a **new store release built before Flutter 3.50.2**, record its font in
the PR that bumps the version, from an APK built at that commit. A release
built with 3.50.2 or newer needs no record: keep the older release's font for
as long as patches still go to it.

```bash
bash .github/scripts/check_icon_font.sh --update \
  build/app/outputs/flutter-apk/app-prod-release.apk 1.5.0+12
```

From then on PRs are checked against that release, before it is published.
If the release stalls and patches must go to the old one again, the patched
code has to match the old font anyway: revert the recorded font together with
the changes that altered it, in one PR. Shorebird's dry run checks the real
target either way; this check only catches it earlier.

### Checklist for every patch

- [ ] No change under `android/` or `ios/`, no new plugin and no
      `pubspec.lock` change.
- [ ] Assets changed only if the release was built with Flutter 3.50.2 or
      newer, and the dry run lists only the assets you meant to change.
- [ ] Release built before Flutter 3.50.2: the PR's build passed the icon font
      check ([the icon font](#the-icon-font)).
- [ ] Analyzer and tests pass on the exact commit being patched.
- [ ] Both dry runs end "No issues detected".
- [ ] Both stores published to `staging`, with the same patch number.
- [ ] Tested with `shorebird preview --track=staging` (or noted why not).
- [ ] Promoted on both stores together, by whoever owns the release.
- [ ] Watch crash reports afterwards; `rollback` if something breaks.

### Checklist for every store release

- [ ] The same version and build number on both stores, from one `master`
      commit.
- [ ] Android: pushed the `v*` tag; `release.yml` made the Shorebird release.
- [ ] iOS: `release.yml`'s iOS job passed (or *Release (iOS)* after a fix);
      uploaded that exact `.ipa` with Transporter. (Built on a Mac instead:
      added its line to `ios/shorebird_releases.txt`.)
- [ ] No expiry warning in the iOS job; if there is one, renew before the
      date ([iOS signing](#ios-signing)).
- [ ] A real iPhone registered with the Apple team before the iOS release, so
      patches can be previewed on it.
- [ ] Built before Flutter 3.50.2 only: recorded the release's icon font
      (`check_icon_font.sh --update`), so patches on it are checked against it
      ([the icon font](#the-icon-font)).

## Release notes

[`release_notes.sh`](../.github/scripts/release_notes.sh) reads the commits
between the previous `vX.Y.Z` tag reachable from the new tag and the new tag
(merge commits skipped), and sorts them by Conventional Commit type:

| Section | Commit types |
|---|---|
| Breaking changes | any type with `!` (`feat!:`), or a `BREAKING CHANGE:` footer |
| Features | `feat` |
| Improvements | `refactor`, `style`, `improve`, `enhance`, `ui`, `ux` |
| Bug fixes | `fix` |
| Performance | `perf` |
| Other changes | everything else — `docs`, `test`, `chore`, `ci`, `build`, … and **every commit without a conventional prefix**, listed verbatim |

Nothing is rewritten or summarised: each line is the commit subject with a
link to the commit. When more than half the commits lack a prefix, the notes
say so. The first release (no earlier tag) lists the whole history. The
release body starts with a table of version, versionCode, application ID,
commit, build time and run link.

Preview the notes before tagging:

```bash
git fetch --tags
bash .github/scripts/release_notes.sh origin/master   # what the next tag would get
```

Current state (2026-11): about half of the history uses conventional prefixes,
so expect a long *Other changes* section until that improves.

## Versioning

- **The first release is `1.0.0+1`.** The installed versionName and
  versionCode show at the bottom of Settings (`core/config/app_version.dart`),
  so testers can quote the exact build.
- **versionName / versionCode come from `pubspec.yaml`** (`version: X.Y.Z+N`)
  — no version is hardcoded anywhere else. Rules per channel are in
  [`version.sh`](../.github/scripts/version.sh); run it locally to see exactly
  what CI would use:

  ```bash
  bash .github/scripts/version.sh dev      # or ci | nightly | stable | release
  ```

- **Release and stable** builds use `X.Y.Z` and the pubspec build number `N`,
  bumped by hand per release and enforced to grow by `check_release_tag.sh`.
  A stable APK built after `v1.1.0` but before the next bump carries the same
  versionCode as `v1.1.0`, so either installs over the other.
- **Dev and nightly** builds use the number of commits on the built commit
  (`git rev-list --count HEAD`) as versionCode: it only grows on `staging`, is
  the same for a dev and a nightly build of the same commit, and can be
  reproduced locally. A force-push that removes commits from `staging` would
  make it go down — don't force-push `staging`.

## Secrets and repository settings

### Secrets

Signing values live in GitHub **environments** (Settings → Environments →
*name*). Both environments use the same names:

| Name | Kind | Value |
|---|---|---|
| `ANDROID_KEYSTORE` | secret | The `.jks` keystore, base64-encoded on one line |
| `ANDROID_KEYSTORE_PASSWORD` | secret | Keystore password |
| `ANDROID_KEY_PASSWORD` | secret | Key password (same as the keystore password for PKCS12 keystores) |
| `ANDROID_KEY_ALIAS` | **variable** | Key alias inside the keystore |

The alias is deliberately a *variable*: GitHub masks secret values in every
log and output, and an alias such as `mulearn-dev` or `upload` appears in
artifact names and step names — a masked job output is silently dropped.

| Environment | Holds | Used by |
|---|---|---|
| `Production` | the production key for `org.mulearn.app` | stable, release, patch |
| `Development` | a separate test key, never used for production | dev (staging), nightly, manual dev |

The `Production` environment also needs the secret `SHOREBIRD_TOKEN`: a
Shorebird API key (a service account's, ideally), used by release builds and
the two patch workflows.

Repository secret `ADD_TO_PROJECT_TOKEN` is used only by `triage.yml`.
`GITHUB_TOKEN` is built in. No secret is needed for API hosts: the envied
output `lib/core/config/env.g.dart` is committed and CI doesn't run
`build_runner`.

Creating a keystore and its values (JDK `keytool`, GitHub CLI):

```bash
keytool -genkeypair -v -keystore upload.jks -storetype PKCS12 \
  -keyalg RSA -keysize 4096 -validity 10000 -alias upload \
  -dname "CN=muLearn Android, O=GTech muLearn, C=IN"
# keytool prompts for the password; for PKCS12 the key password is the same.

base64 -w0 upload.jks | gh secret set ANDROID_KEYSTORE -e Production
gh secret set ANDROID_KEYSTORE_PASSWORD -e Production   # paste when prompted
gh secret set ANDROID_KEY_PASSWORD      -e Production   # same password
gh variable set ANDROID_KEY_ALIAS       -e Production --body upload
```

Keep the `.jks` and its password in the team password manager. Never commit
either — `.gitignore` excludes `*.jks`, `*.keystore` and `key.properties`.

### iOS signing

The iOS job signs with its **own** Apple Distribution certificate, so revoking
it never breaks a Mac. All four are secrets in the `Production` environment:

| Name | Value |
|---|---|
| `IOS_DIST_CERT_P12` | The CI Apple Distribution certificate **with its private key**, `.p12`, base64 on one line |
| `IOS_DIST_CERT_PASSWORD` | The `.p12`'s password |
| `IOS_PROVISIONING_PROFILE` | The **muLearn App Store** profile, `.mobileprovision`, base64 on one line |
| `IOS_KEYCHAIN_PASSWORD` | Any long random string; locks the runner's temporary keychain |

No Apple ID password and no App Store Connect API key are stored.

Setting them up (Account Holder or Admin of team ZBXJU7MNW3):

1. [Identifiers](https://developer.apple.com/account/resources/identifiers/list)
   → `org.mulearn.app`: **Push Notifications** and **Sign in with Apple** on.
2. On a Mac: Keychain Access → Certificate Assistant → *Request a Certificate
   From a Certificate Authority*, saved to disk. Then
   [Certificates](https://developer.apple.com/account/resources/certificates/list)
   → **+** → *Apple Distribution* → upload the request → download and open
   the certificate. In Keychain Access, under *My Certificates*, export
   *Apple Distribution: MULEARN FOUNDATION* (the new one, with its key) as
   `mulearn-ci.p12` with a strong password.
3. [Profiles](https://developer.apple.com/account/resources/profiles/list) →
   **+** → *App Store Connect* → App ID `org.mulearn.app` → tick the new CI
   certificate (and a Mac's distribution certificate too, if that Mac should
   still be able to build releases) → name it exactly **muLearn App Store** →
   download.
4. Store the values (nothing passes through a chat or a log):

   ```bash
   base64 -i mulearn-ci.p12 | tr -d '\n' | gh secret set IOS_DIST_CERT_P12 -e Production
   gh secret set IOS_DIST_CERT_PASSWORD -e Production        # paste when prompted
   base64 -i muLearn_App_Store.mobileprovision | tr -d '\n' | gh secret set IOS_PROVISIONING_PROFILE -e Production
   openssl rand -base64 32 | gh secret set IOS_KEYCHAIN_PASSWORD -e Production
   ```

5. Keep the `.p12` and its password in the team password manager, then delete
   the local files. Never commit them.

**Both expire after a year.** The iOS job warns 30 days ahead. Renew as in
[Rotating signing credentials](#rotating-signing-credentials).

### Repository settings

| Setting | Value |
|---|---|
| Default branch | `dev` (PRs target it by default; the nightly schedule runs from it) |
| Environment `Production` | deployment branches: `master` and tags `v*`; required reviewer before a job may use it |
| Environment `Development` | no restrictions (holds only the test key) |
| Branch protection `master` | PR required, 1 approval, checks `Android / Validate` + `Android / Build APK`, no force-push or deletion; admins may bypass |
| Branch protection `staging` | PR required, checks `Android / Validate` + `Android / Build APK`, no force-push or deletion |
| Branch protection `dev` | PR required, check `Android / Validate`, no force-push or deletion |

With one approval required, a PR author can't approve their own PR; an admin
can still merge with *bypass branch protections* when nobody else is available.

## Downloading and installing APKs

- **Latest dev build:** the `dev-latest` pre-release —
  <https://github.com/gtech-mulearn/mulearn-app/releases/tag/dev-latest>.
- **Any dev, nightly or stable build:** Actions → pick the run → *Artifacts*
  at the bottom of the summary page. Each artifact is the `.apk` itself, not a
  zip. Downloading artifacts requires a GitHub login. From a terminal (not
  `gh run download`, which tries to unzip the APK itself and fails):

  ```bash
  gh run list --workflow nightly.yml --limit 5
  gh api repos/gtech-mulearn/mulearn-app/actions/runs/<run-id>/artifacts --jq '.artifacts[] | "\(.id) \(.name)"'
  gh api repos/gtech-mulearn/mulearn-app/actions/artifacts/<artifact-id>/zip > mulearn.apk
  ```

- **Releases:** <https://github.com/gtech-mulearn/mulearn-app/releases> —
  check the file against `SHA256SUMS.txt` with `sha256sum -c`.

To install, open the APK on the phone (allow *install unknown apps* for the
browser/file manager) or `adb install -r <file>.apk`. Android refuses an
update signed with a different key, or with a lower versionCode — uninstall
first in that case (this happens once when dev builds move from the old
debug-signed builds to the Development key).

## Troubleshooting

Open the failed run; the first red step says which stage failed.

| Symptom | Cause / fix |
|---|---|
| **Check formatting** fails on a PR | Files the PR changed aren't `dart format`ted. Run the command printed in the log — `dart format <files>` — and push. Format named files only, never a folder (that rewrites generated code). Promotion PRs (`dev → staging`, `staging → master`) only get a report: their changes were already gated on the way into `dev`. |
| **Analyze** or **Test** fails | Reproduce with `flutter analyze` / `flutter test` locally (same Flutter 3.47.9). Nothing is built or published until they pass. |
| **Install dependencies** fails with a lockfile error | `pubspec.lock` doesn't match `pubspec.yaml`. Run `flutter pub get` locally and commit the lock file. |
| `Missing signing value(s)` (stable/release) | Production environment secrets or the `ANDROID_KEY_ALIAS` variable missing or misnamed — see [Secrets](#secrets). |
| `Missing signing value(s)` although the environment has them | The caller workflow lacks `secrets: inherit`. A reusable workflow only sees secrets its caller passes, even when its own job names the environment. |
| `The keystore did not open …` | `ANDROID_KEYSTORE_PASSWORD` or `ANDROID_KEY_ALIAS` doesn't match the keystore, or `ANDROID_KEYSTORE` isn't the base64 of the `.jks`. |
| A job output is empty / `Artifact not found for name: .apk` | The output contained a secret's value and GitHub dropped it ("Skip output … since it may contain secret"). Don't store non-secret values (like the alias) as secrets. |
| Gradle: `Prod release builds need android/key.properties` | A prod release was built without signing. In CI this means `signing: required` was bypassed; locally, create `android/key.properties`. |
| Run waits on **Review deployments** | Production needs an approval. Approve it from the run page. |
| `Branch "…" is not allowed to deploy to Production` | Stable/release builds only run from `master` or a `v*` tag. Don't run *Stable build* manually on another branch. |
| **Check tag** fails | Message says which rule: tag format, pubspec mismatch, commit not on `master`, or version/build number not above the previous release. Fix, then move the tag ([Creating a release](#creating-a-release)). |
| `Shallow clone: …` | A job that needs history was checked out with `fetch-depth: 1`. Keep `fetch-depth: 0` in the build job. |
| Nightly didn't build | `staging` unchanged since the last nightly (the run says *skipping tonight*), schedule paused after 60 days of inactivity, `nightly.yml` missing on `dev`, or `staging` missing (the run fails with an error). |
| Phone says *App not installed* | Different signing key or lower versionCode than the installed copy. Uninstall, then install. |
| `dev-latest` didn't update | Only pushes to `staging` refresh it (not manual runs), and a newer push cancels an older run. |
| Nothing built after merging into `dev` | By design: `dev` builds nothing. Promote to `staging`. |

## Reproducing a build locally

With Flutter **3.47.9** and JDK 21 (what CI pins):

```bash
flutter pub get --enforce-lockfile

# validation, as CI runs it
bash .github/scripts/format_check.sh origin/dev   # files changed vs dev (blocking in PRs)
bash .github/scripts/format_check.sh              # whole-repo report
flutter analyze
flutter test

# the exact version numbers CI would use
bash .github/scripts/version.sh dev

# dev APK (debug-signed unless android/key.properties exists)
flutter build apk --release --flavor dev -t lib/main_dev.dart \
  --build-name 1.0.0-dev.84 --build-number 84
# → build/app/outputs/flutter-apk/app-dev-release.apk

# prod APK / AAB — needs android/key.properties (below)
flutter build apk --release --flavor prod -t lib/main_prod.dart
flutter build appbundle --release --flavor prod -t lib/main_prod.dart
# → build/app/outputs/bundle/prodRelease/app-prod-release.aab
```

For a signed local build create `android/key.properties` (gitignored):

```properties
storeFile=/absolute/path/to/upload.jks
storePassword=<password>
keyAlias=upload
keyPassword=<password>
```

A relative `storeFile` is resolved from `android/app/`. Delete the file when
you're done.

## Rotating signing credentials

**Passwords only** (same key): copy the key into a new keystore with a new
password — reliable for PKCS12, where store and key password are one.

```bash
keytool -importkeystore -srckeystore upload.jks -destkeystore upload-new.jks \
  -deststoretype PKCS12          # prompts: new password, then the old one
keytool -list -keystore upload-new.jks   # check it opens with the new password
base64 -w0 upload-new.jks | gh secret set ANDROID_KEYSTORE -e Production
gh secret set ANDROID_KEYSTORE_PASSWORD -e Production
gh secret set ANDROID_KEY_PASSWORD -e Production
```

**Development test key:** generate a new keystore (as in [Secrets](#secrets)),
replace the `Development` secrets and alias variable, and tell testers to
uninstall Mulearn Dev once before installing the next build.

**Production key:** treat it as permanent. Every installed copy of
`org.mulearn.app` only accepts updates signed with it.

**Application id:** the Android id is `org.mulearn.app` (dev: `org.mulearn.app.dev`),
the same as the iOS bundle id and the Google Play listing. It was
`org.mulearn.muapp` until 1.0.0+3; copies of that APK installed from GitHub
Releases don't update to the new id and have to be installed again. The Kotlin
namespace (`org.mulearn.muapp`) is only the source package and is unchanged.
When push is turned on, register the Firebase Android app and the Google
sign-in Android client for the new id and the signing key's SHA-1.

- *If it leaks or is lost and the app is on Google Play with Play App
  Signing:* it is the upload key; request an upload-key reset in Play Console,
  then replace the `Production` values with the new key.
- *For APKs installed from GitHub Releases:* a new key means users must
  uninstall and reinstall. Android 9+ supports signing-key rotation (APK
  Signature Scheme v3, `apksigner rotate` lineage), but the Gradle setup here
  doesn't do it; that would be a separate change.

After replacing values, run *Stable build* manually on `master` to confirm the
new key works before the next release.

**iOS certificate and profile** (yearly, or at once if the `.p12` leaks):
make a new CI certificate (step 2 of [iOS signing](#ios-signing)), edit the
**muLearn App Store** profile to use it (or regenerate it after it expires),
then replace `IOS_DIST_CERT_P12`, `IOS_DIST_CERT_PASSWORD` and
`IOS_PROVISIONING_PROFILE`. Revoke the old certificate in the Apple Developer
portal if it leaked: apps already on the App Store keep working. A capability
change on `org.mulearn.app` (such as a new entitlement) also needs the profile
regenerated and `IOS_PROVISIONING_PROFILE` replaced.
