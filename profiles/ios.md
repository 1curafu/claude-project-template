# Profile: iOS app (Swift / SwiftUI)

## Gates
- `xcodebuild test -scheme {{Scheme}} -destination 'platform=iOS Simulator,name={{iPhone model}}'` (unit + UI tests)
- SwiftLint (0 errors) · build for Release · strict concurrency warnings treated as errors where the project enables it.
- Snapshot tests for key screens if used.

## Device / visual pass
iOS Simulator by default (iPhone SE, standard, Pro Max, iPad portrait/landscape); the owner's phone only when they ask.
Dynamic Type (largest size), VoiceOver labels, Reduce Motion, dark/light if both exist. Compare against the approved
design per component (SAME/DIFFERS).

## Mutation
Muter (Swift) on changed files for light tier, or targeted manual mutations recorded in the hand-off.

## Caution areas
Keychain and tokens, App Group/extension data, in-app purchases (StoreKit), push entitlements, background tasks, offline
writes, privacy manifest, App Review rules, minimum OS. SwiftPM binary artifacts can hang on a hidden keychain prompt.

## Release
Version + build per `versioning.md` (build never resets); TestFlight build is the one that ships; App Store Connect text,
screenshots, review notes and a reviewer account prepared before submission; the server ships first.
