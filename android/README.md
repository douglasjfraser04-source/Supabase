# Android — SocialConnect

Kotlin + Jetpack Compose app. Requires JDK 17 + Android SDK.

## Setup

```bash
cp local.properties.example local.properties
# Set SUPABASE_URL + SUPABASE_ANON_KEY (from `supabase status` or hosted project).
# local.properties is git-ignored — never commit real keys.
```

## Build / run

```bash
gradle assembleDebug   # or ./gradlew assembleDebug after `gradle wrapper`
gradle test            # unit tests
```

Run on emulator/device via Android Studio. Deep link: `socialconnect://auth-callback`.

## Dependencies

- `supabase-kt` — https://github.com/supabase/supabase-kt
- Jetpack Compose (Material 3), Navigation Compose, Lifecycle ViewModel

See `gradle/libs.versions.toml` for versions.
