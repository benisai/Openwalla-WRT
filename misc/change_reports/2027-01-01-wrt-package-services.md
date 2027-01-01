# WRT Package and Router Service Identity

## Scope

- Fresh Android application ID/namespace and iOS bundle ID: `app.openwalla.wrt`.
  Move MainActivity to the matching Kotlin package path; use
  `app.openwalla.wrt.RunnerTests` for iOS tests and update the Play Store URL.
- Rename owned router init services, executable helpers, cron runners, updater,
  standalone library, and their source payloads to `openwalla-wrt-*`.
- Update app RPC/SSH/process checks, helper dependency calls, installer/uninstaller
  paths, component manifest, bundled assets, ACL permissions, and related tests.
  Third-party services such as netifyd, dnsmasq, and adblock keep their names.
- Use the rpcd group/file `openwalla-wrt` / `openwalla-wrt.json`.
- Keep Openwalla-WRT branding, the WRT repository, internal Dart imports, UCI
  schema, database formats/paths, and external Netify server implementation.
  No migration aliases are added: this is a separate fresh mobile installation
  and requires fresh deployment of the renamed router scripts/ACL.
- App version: 1.0.608+510; helper version: 2027.01.01.3.

## Verification

- Add package/activity consistency, source-manifest resolution, owned service
  prefix, ACL coverage, and stale-service-reference regression checks.
- Full Flutter suite: 657 passed, two failures reported. The dynamic watchdog
  fixture still expected the old cron-runner filename; corrected it and reran
  all namespace/watchdog checks (14 passed). The remaining pre-existing failure
  is `openwalla_runtime_paths_test.dart`, which flags the unchanged AdBlock DNS
  log default `/tmp/openwalla-dnsmasq.log` outside the shared runtime directory.
- Full Flutter analysis passed after fixing two new test-style warnings.
  Native plist/project/XML validation, syntax checks for all 62 router shell
  files, and git whitespace checks passed.
- No hardware/router deployment, Android/iOS build, or external server changes.
