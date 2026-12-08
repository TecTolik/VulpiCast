# Tech Stack

<!-- An index, not a manual. New libraries or services are owner decisions: amend-rule. -->

## Version requirements

| Component | Version | Why |
|---|---|---|
| Rust | stable, edition 2021, target `x86_64-pc-windows-gnu` | local toolchain under `.tools/` (`scripts/bootstrap-toolchain.ps1`); no global Rust needed |
| MinGW GCC | from `scripts/bootstrap-toolchain.ps1` | links the GNU target; C sources such as fdk-aac do not build with GCC 14 and later |
| Inno Setup | 7 | `build.ps1` looks for `ISCC.exe` of version 7 |
| Windows | 10 or 11, 64-bit | installer `MinVersion=10.0`, x64 only |

## Subsystems

| Crate | Purpose |
|---|---|
| `airplay-core` | shared types, errors, feature bits, codecs, stream config; no workspace dependencies |
| `airplay-crypto` | SRP-6a, Ed25519, X25519, ChaCha20-Poly1305, AES, HKDF, TLV8 |
| `airplay-discovery` | mDNS browsing and TXT record parsing |
| `airplay-pairing` | HomeKit transient pairing, pair-verify |
| `airplay-rtsp` | RTSP and binary plist, two-phase SETUP |
| `airplay-audio` | ALAC encoding, RTP, buffering, EQ; optional `aac` feature |
| `airplay-timing` | PTP and NTP timing |
| `airplay-resampler` | sample-rate conversion (rubato) |
| `airplay-client` | high-level sender API, speaker groups |
| `homepod-cast` | the Windows app `vulpicast`: tray, WASAPI loopback, settings window, hotkeys |
| `airplay-tui`, `airplay-bluetooth` | side branch for Raspberry Pi and Linux; not part of the Windows product |

Protocol details: `AIRPLAY_2_SPEC.md`. Timing and jitter: `JITTER.md`. Resampling: `docs/AUDIO_RESAMPLING.md`.
Bluetooth on the Pi: `docs/BLUETOOTH_*.md`. Agent guidance per topic: `docs/agents/`.

## Third-party dependencies

| Dependency | Use | Note |
|---|---|---|
| tokio | async runtime | |
| mdns-sd | discovery | |
| RustCrypto crates, dalek crates, num-bigint, rsa | crypto | secrets zeroized (`invariants.md`) |
| symphonia, alac-encoder, rubato | audio decode, encode, resample | |
| fdk-aac | optional AAC | off in the Windows build (`invariants.md`, licensing) |
| wasapi, tray-icon, windows-sys, winresource | Windows app | |

Upstream projects: HomePod Cast and airplay2-rs (`README.md`, "Open source").

## Build, release and environments

No CI. `build.ps1` builds `vulpicast` with `--locked` and the installer into `dist/`; `utils/sign-release.ps1` signs
locally. Releases are published on GitHub Releases. Gates and commands: `AGENTS.md`.
