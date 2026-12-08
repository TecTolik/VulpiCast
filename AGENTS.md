# AGENTS.md

Guidance for coding agents (Claude Code, Codex) in this repository. `CLAUDE.md` imports this file.

## Read first

The constitution in `.constitution/` is the standing truth of the project. Read `brief.md` first, the rest when the
task needs it.

| File | Content | Read when |
|---|---|---|
| [`brief.md`](.constitution/brief.md) | what VulpiCast is, for whom, how it is built | always, first |
| [`invariants.md`](.constitution/invariants.md) | rules no change may break | before specs, plans, reviews and changes to privacy, security, dependencies, licensing |
| [`tech-stack.md`](.constitution/tech-stack.md) | versions, crates, dependencies, build | when planning and building |
| [`personas/`](.constitution/personas/README.md) | who uses VulpiCast | for decisions that affect users |
| [`vocabulary.md`](.constitution/vocabulary.md) | terms with a project-specific meaning | in discussions, specs and user-facing text |
| [`voice.md`](.constitution/voice.md) | how the product speaks | for every text users see |
| [`roadmap.md`](.constitution/roadmap.md) | direction | when prioritizing |

The constitution changes only with the owner's explicit consent (CJWorkbench skill `amend-rule`).

Guidance per topic:

| File | Read when |
|---|---|
| [`docs/agents/protocol.md`](docs/agents/protocol.md) | protocol, pairing, timing, real devices, debugging |
| [`docs/agents/rust.md`](docs/agents/rust.md) | writing or reviewing Rust code |
| [`docs/agents/raspberry-pi.md`](docs/agents/raspberry-pi.md) | the Raspberry Pi and Linux side branch |

## How we work

The project uses the CJWorkbench workflow (`.workflow/settings.json`). Every change takes one of three paths:

- **bugfix:** a test proves the defect first, then the fix.
- **do-it:** small work that decides nothing new (maintenance, docs, dependency updates).
- **spec:** new behavior, architecture or anything across several crates: a short spec in `.specs/<change-id>/`,
  checked before planning and building.

Work happens on a branch per change in its own worktree (`../.worktrees/VulpiCast/<branch>`) from `origin/main`,
with a pull request. Backlog: `.workflow/backlog.md`.

## Commands

The Rust toolchain is local under `.tools/` (`scripts/bootstrap-toolchain.ps1`). Without a global toolchain, run
every `cargo` command below through `scripts/cargo.ps1`, e.g. `.scriptscargo.ps1 test --workspace --locked`.
The gates are listed in `.workflow/settings.json`; `.uild.ps1` builds the release and the installer.

Get the IP addresses of the AirPlay devices on the network using the debug_devices

```bash
cargo run -p airplay-discovery --example debug_devices
```

```bash
# Run all tests
cargo test --workspace

# Run single crate tests
cargo test -p airplay-core

# Run specific test
cargo test -p airplay-crypto srp::tests::client_server_roundtrip

# Check without building
cargo check --workspace

# Format code
cargo fmt --all

# Lint
cargo clippy --workspace

# Cross-compile for Pi Zero
./utils/cross-compile.sh

# Setup deps on Pi (native build)
./utils/setup-deps.sh
```

## When Stuck

1. Check `AIRPLAY_2_SPEC.md` for protocol details
2. Use real device testing with logs
