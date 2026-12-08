# Backlog

The section is the priority. One line per entry. Nothing changes without the owner's yes.
Format: `- **<short title>:** <problem or benefit in one sentence> (<origin>, <YYYY-MM-DD>)`

## Dringend

- **Check SETUP plist logging for key material:** `crates/airplay-rtsp/src/session.rs` logs every SETUP plist value at debug level, which may include key material and would break the invariant "Key material is wiped and never logged" (onboarding, 2026-12-08)

## Bald

- **Make formatting and lints gate-ready:** `cargo fmt --all -- --check` fails and clippy reports about 120 warnings, so neither can be a hard gate yet; clean up, then add `fmt --check` and `clippy -D warnings` to `gates.cheap` (onboarding, 2026-12-08)

## Später

## Irgendwann
