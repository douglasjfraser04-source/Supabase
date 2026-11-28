# SocialConnect

A social networking app — connect with people around the world — for **iOS and Android**, backed by **Supabase** (Postgres + Auth + Storage).

> Sign up / log in, create a profile, post updates, follow people, like and comment.

## Architecture

```text
┌─────────────┐     ┌─────────────┐
│  iOS (SwiftUI)│     │ Android (Kotlin + Compose) │
└──────┬──────┘     └──────┬──────┘
       │  supabase-swift   │  supabase-kt
       └────────┬──────────┘
                ▼
   ┌──────────────────────────────┐
   │ Supabase                     │
   │  Auth (email/password)       │
   │  Postgres (RLS enforced)     │
   │  Storage (avatars, post imgs)│
   └──────────────────────────────┘
```

- **No custom auth server.** Email/password via Supabase Auth (PKCE + deep-link callback).
- **Row Level Security on every table.** Clients use the `anon` key only; the `service_role` key never ships in the apps.
- **Schema lives in git** under `supabase/migrations/` — no dashboard-only state.

## Project structure

```text
.
├── supabase/
│   ├── config.toml
│   ├── migrations/20260101000000_init.sql   # schema + RLS + storage buckets
│   ├── seed.sql
│   └── tests/rls_test.sql                   # pgTAP RLS tests
├── ios/                                     # SwiftUI app (XcodeGen)
│   ├── project.yml
│   └── SocialConnect/
├── android/                                 # Kotlin + Compose app (Gradle)
│   └── app/src/main/java/com/socialconnect/app/
├── .github/workflows/ci.yml
└── .env.example
```

## Quickstart

### 1. Supabase (local)

```bash
# Install CLI: https://supabase.com/docs/guides/cli
supabase start
supabase status          # note URL + anon key
cp .env.example .env     # fill in values from `supabase status`
supabase db reset        # apply migrations + seed
```

### 2. iOS

Requires macOS + Xcode 15+.

```bash
cd ios
brew install xcodegen    # if needed
xcodegen generate
open SocialConnect.xcodeproj
# Create ios/SocialConnect/Config.xcconfig from Config.xcconfig.example,
# set SUPABASE_URL + SUPABASE_ANON_KEY, run on Simulator / device.
```

### 3. Android

Requires JDK 17 + Android Studio (or SDK cmdline tools).

```bash
cd android
cp local.properties.example local.properties   # set SUPABASE_URL + SUPABASE_ANON_KEY
./gradlew assembleDebug                        # or: gradle assembleDebug
# Run on emulator / device via Android Studio.
```

> **Secrets:** `.env`, `ios/SocialConnect/Config.xcconfig`, and `android/local.properties` are git-ignored. Never commit real keys. The `SERVICE_ROLE_KEY` is server-only and must never appear in either app.

## Features

- [x] Sign up / log in / log out (Supabase Auth)
- [x] Profile (`username`, `display_name`, `avatar_url`, `bio`) — auto-created on sign-up
- [x] Posts (text + optional image)
- [x] Follow / unfollow, likes, comments
- [ ] Push notifications, DMs, moderation (roadmap)

## Testing

```bash
# RLS / schema tests (pgTAP)
supabase test db

# Android unit tests
cd android && gradle test

# iOS unit tests (on macOS)
cd ios && xcodebuild test -scheme SocialConnect -destination 'platform=iOS Simulator,name=iPhone 15'
```

CI (`.github/workflows/ci.yml`) runs all three on every PR.

## Publishing

- **iOS:** Archive in Xcode → App Store Connect. Bundle ID: `com.socialconnect.app`. URL scheme: `socialconnect://`.
- **Android:** `gradle bundleRelease` → Play Console. Application ID: `com.socialconnect.app`. Deep link: `socialconnect://auth-callback`.

See `ios/README.md` and `android/README.md` for platform details.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Branch from `main`, keep PRs small, and add/adjust tests for any schema or auth change.

## License

See [LICENSE](LICENSE).
