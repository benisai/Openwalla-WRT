# WRT Repository Rename

## Scope

- Point router setup, detached installer bootstrap, standalone helpers, component
  updates, and the external Netify server installer at `benisai/Openwalla-WRT`.
- Update app download/version checks, About/help links, release tooling, GitHub
  issue configuration, store metadata, and documentation/clone instructions.
- Preserve the Openwalla product name, package IDs, services, paths, and existing
  repository/ref/raw-base environment overrides. Existing deployed app binaries
  and router scripts still need updating; this cannot rewrite installed copies.
- Change this checkout's origin to the renamed repository (local Git metadata).
- Correct the initially requested APK suffix to WRT using the same files as
  commit `6d57d2d`, including this existing report.
- App version: 1.0.606+508; router helper version: 2027.01.01.2.

## Verification

- Added URL regression coverage for app links/connectivity and stale references
  across active source, script, metadata, and documentation files. Both earlier
  repository destinations are now rejected by the regression check.
- All 18 focused repository, router setup/install/component, and app-version
  tests passed. Targeted Flutter analysis (seven files), syntax checks for all
  five changed shell scripts, and git whitespace checks passed.
- Verified Git access to the new repository. No router installation, APK build,
  or live package installation is performed for this URL-only change.
