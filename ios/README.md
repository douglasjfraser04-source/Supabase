# iOS — SocialConnect

SwiftUI app. Requires macOS + Xcode 15+.

## Setup

```bash
brew install xcodegen   # generates SocialConnect.xcodeproj from project.yml
xcodegen generate
open SocialConnect.xcodeproj
```

Create `SocialConnect/Config.xcconfig` from `Config.xcconfig.example` and set
`SUPABASE_URL` + `SUPABASE_ANON_KEY` (from `supabase status` or the hosted project).
`Config.xcconfig` is git-ignored — never commit real keys.

## Run

Select the `SocialConnect` scheme, run on Simulator or device.
URL scheme: `socialconnect://` (auth callback: `socialconnect://auth-callback`).

## Dependencies (SPM)

- `supabase-swift` — https://github.com/supabase/supabase-swift

## Tests

```bash
swift test   # core/validation tests via SwiftPM (no Xcode needed; also used by CI)
xcodebuild test -scheme SocialConnect -destination 'platform=iOS Simulator,name=iPhone 15'
```
