# Profile: Android app (Kotlin / Jetpack Compose)

## Gates
- `./gradlew testDebugUnitTest` · `./gradlew connectedDebugAndroidTest` (emulator) · `./gradlew lint ktlintCheck detekt` (0 errors)
- `./gradlew assembleRelease` (R8 on) · Compose screenshot tests if used.

## Device / visual pass
Emulators: small phone, standard, large, tablet, foldable (folded/unfolded), font scale 2.0, TalkBack, animations off.

## Mutation
Pitest (`pitest` Gradle plugin) on changed classes for light tier.

## Caution areas
Signing keys (never in the repo), Play Integrity, billing library, data backup rules, exported components, permissions,
ProGuard/R8 keep rules, minimum SDK.

## Release
`versionCode` +1 every upload, never reused; internal → closed (14-day rule for new accounts if applicable) → production;
Play Console listing and data-safety form kept in step with the code.
