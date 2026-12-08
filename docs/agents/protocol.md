# AirPlay 2 protocol work

Protocol knowledge for agents: the spec, pairing, timing, real devices and debugging. Back to [`AGENTS.md`](../../AGENTS.md).

## Key constraints

**Key constraint:** Use HomeKit transient pairing to bypass MFi requirements. This works because devices with feature bit 51 (SupportsUnifiedPairSetupAndMFi) WITHOUT bit 26 (Authentication_8) accept software-only authentication.

**PTP Timing:** Works via BMCA yield flow (Mac-style). The sender sends 3 Syncs with Priority1=250, yields to HomePod (Priority1=248), then syncs as slave. Uses PT=87 sync packets (28 bytes, PTP clock time + master clock ID) instead of PT=84 NTP sync. Test with: `sudo cargo run --example test_gptp -- <ip> 7000 <audio-file>`

## Spec reference

**Read `AIRPLAY_2_SPEC.md` in the project root before implementing protocol details.** It contains:
- Complete protocol flows with message formats
- Cryptographic algorithm parameters
- Binary plist field names and values
- RTP packet structures
- Timing protocol details

When in doubt, check the spec first.

## Real devices

### Real Device Testing
Once discovery works, capture TXT records from real devices:
```bash
# macOS
dns-sd -B _airplay._tcp local.
dns-sd -L "Device Name" _airplay._tcp local.

# Linux
avahi-browse -r _airplay._tcp
```

### Known Apple TV 4K Features
```
features=0x445F8A00,0x1C340
srcvers=366.0
model=AppleTV5,3
```


## Debugging tips

### Enable Tracing
```rust
// In tests or examples:
tracing_subscriber::fmt()
    .with_max_level(tracing::Level::DEBUG)
    .init();
```

### Hex Dump Packets
```rust
fn hex_dump(data: &[u8]) -> String {
    data.iter().map(|b| format!("{:02x}", b)).collect::<Vec<_>>().join(" ")
}
```
