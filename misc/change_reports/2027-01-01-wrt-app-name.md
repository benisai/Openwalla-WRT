# Openwalla-WRT App Name

## Scope

- Rename Android/iOS launcher labels and all three iOS build-configuration
  display-name settings to Openwalla-WRT.
- Share the Flutter display name through AppConfig across the app title, login,
  splash, About, onboarding, and More heading. Fit the longer main titles within
  narrow screens. Keep the existing logo.
- Update current store metadata, release titles/artifact names, README, and
  privacy/release documentation to identify the OpenWrt app as Openwalla-WRT.
- Preserve Android/iOS application IDs, Dart package/imports, saved-profile
  schemas, credentials, router script/service names, and repository URLs.
  This is a display rename, not a separately installable application identity.
  A future Ubuntu app needs a different package ID to coexist with this app.
- App version: 1.0.607+509. No router scripts changed; helper version is unchanged.

## Verification

- Added launcher/store/release-name regression checks and narrow/tablet splash
  layout tests with larger text. Updated the existing login-brand assertion.
- All 29 focused branding, offline/login, profile-backup, repository URL, and
  version tests passed. Targeted Flutter analysis (nine files), Android XML,
  iOS plist/project validation, release shell syntax, and whitespace checks passed.
- No APK/AAB/iOS build or physical-device launcher verification performed.
