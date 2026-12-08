# Backlog

The section is the priority. One line per entry. Nothing changes without the owner's yes.
Format: `- **<short title>:** <problem or benefit in one sentence> (<origin>, <YYYY-MM-DD>)`

## Dringend


## Bald

- **Make key material unprintable:** wrap keys (shk, session and pairing keys) in a `Secret` newtype on top of `zeroize` without `Debug`/`Display`, so logging a key is a compile error instead of a review finding; mechanical guard for the invariant "Key material is wiped and never logged" (bugfix fix/stream-key-log, 2026-12-08)
- **Make formatting and lints gate-ready:** `cargo fmt --all -- --check` fails and clippy reports about 120 warnings, so neither can be a hard gate yet; clean up, then add `fmt --check` and `clippy -D warnings` to `gates.cheap` (onboarding, 2026-12-08)

## Später

## Irgendwann
