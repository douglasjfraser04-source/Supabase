# Contributing

## Workflow

1. Branch from `main`: `feat/<short-name>`, `fix/<short-name>`, `chore/<short-name>`.
2. Keep PRs small and focused. One feature/fix per PR.
3. Update `supabase/migrations/` for any schema change — never edit a merged migration; add a new one.
4. Add or update tests for schema/RLS, auth, and validation changes.
5. Run checks locally before pushing (see README → Testing).

## Commits

Use short imperative messages, e.g. `Add follow/unfollow with RLS tests`.

## PR checklist

- [ ] No secrets committed (`.env`, `Config.xcconfig`, `local.properties` untouched)
- [ ] Migration added (if schema changed) + RLS policies + pgTAP tests
- [ ] iOS and Android behavior match (same validation rules)
- [ ] CI green (Supabase tests, Android `gradle test`, iOS `xcodebuild test`)

## Validation rules (shared)

- `username`: 3–30 chars, lowercase letters, digits, `_` only, must start with a letter.
- `display_name`: 1–50 chars.
- `bio`: max 160 chars.
- Post `content`: 1–500 chars.
- Comment `body`: 1–280 chars.

Implementations must stay in sync: `ios/.../Validation.swift` and `android/.../Validation.kt`, with tests on both sides.

## Security

- Clients use `SUPABASE_ANON_KEY` only. `SERVICE_ROLE_KEY` is server-only.
- Every table needs RLS enabled + explicit policies. No `USING (true)` writes.
- Report vulnerabilities privately; do not open public issues for security bugs.
