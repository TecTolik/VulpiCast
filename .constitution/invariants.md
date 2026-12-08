# Invariants

<!-- Rules no spec, plan or code may break. Changes only through the amend-rule skill. -->

## Privacy and network

### Audio stays in the local network

VulpiCast sends audio and control traffic only to AirPlay receivers in the local network; it contacts no external
service, needs no account and sends no usage data.
Why: this is the privacy promise in `README.md` ("Privacy") and the reason people may trust a tool that captures all
PC audio.
Guard: no mechanical guard.

### Inbound access only on private networks

The installer allows inbound connections for `VulpiCast.exe` only in the Windows *private* firewall profile.
Why: on public Wi-Fi the PC must not accept AirPlay traffic from strangers.
Guard: `installer/VulpiCast.iss` (`profile=private`), review only.

## Security

### Key material is wiped and never logged

Secrets from pairing and session crypto (SRP values, private keys, shared secrets, session keys) are zeroized when
dropped and never appear in logs, including debug and hex-dump output.
Why: the log folder is attached to public bug reports.
Guard: `zeroize` in `airplay-crypto`; no guard for logs.

## Dependency direction

### The library knows nothing about its front ends

The `airplay-*` library crates never depend on `homepod-cast`, `airplay-tui` or `airplay-bluetooth`, and
`airplay-core` depends on no other crate of the workspace.
Why: the sender library stays reusable, and the Windows app and the Linux side branch can change independently.
Guard: no mechanical guard (candidate: a check over `cargo metadata`).

## Licensing

### What ships is GPL-2.0 compatible

Every dependency built into the Windows release is compatible with GPL-2.0; the optional `aac` feature (fdk-aac)
stays off in the Windows build.
Why: VulpiCast is distributed as GPL-2.0 software.
Guard: no mechanical guard (candidate: `cargo deny check licenses`).

## Testability

### Default tests need no device

`cargo test --workspace` runs without a speaker, network access, Bluetooth or a sound device; tests that need real
hardware are `#[ignore]` or live under `examples/`.
Why: the gates must run on any developer machine and later in CI.
Guard: the cheap gate itself.

## Release

### One version source

The product version is `[workspace.package].version` in `Cargo.toml`; installer and executable take it from there.
Why: users and bug reports refer to one version number.
Guard: `build.ps1` passes it to the installer; the fallback in `installer/VulpiCast.iss` and the version in
`crates/homepod-cast/VulpiCast.exe.manifest` are not checked yet.
