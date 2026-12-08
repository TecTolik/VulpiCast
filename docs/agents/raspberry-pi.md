# Raspberry Pi side branch

Building and running the Linux side branch (`airplay-tui`, `airplay-bluetooth`) on a Raspberry Pi. It is not part
of the Windows product (see `.constitution/brief.md`). Back to [`AGENTS.md`](../../AGENTS.md).

## Cross-Compilation (Raspberry Pi)

Building on a Pi Zero is slow. Use cross-compilation from a faster machine instead.

### Prerequisites
- Docker installed and running
- Rust toolchain on your dev machine

### Quick Start
```bash
# Pi Zero (ARMv6) - builds and auto-deploys to pi@raspberrypi.local
./utils/cross-compile.sh
```

The script automatically copies binaries to `pi@raspberrypi.local` using sshpass.

### Run on Pi
```bash
ssh pi@raspberrypi.local
./airplay-tui
```

### Manual Deploy (if needed)
```bash
scp target/arm-unknown-linux-gnueabihf/release/airplay-* pi@raspberrypi.local:~/
```

### Target Reference
| Device | Architecture | Target |
|--------|-------------|--------|
| Pi Zero, Zero W, 1 | ARMv6 | `arm-unknown-linux-gnueabihf` |
| Pi 2, 3, 4, Zero 2 W | ARMv7 | `armv7-unknown-linux-gnueabihf` |
| Pi 3, 4, 5 (64-bit OS) | AArch64 | `aarch64-unknown-linux-gnu` |


Note: Avoid builds on Pi Zero due to limited RAM and CPU.
