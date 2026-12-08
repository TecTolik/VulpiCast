# Vocabulary

| Term | Meaning in this project | Not to be confused with |
|---|---|---|
| Speaker | an AirPlay 2 receiver the user streams to (HomePod, Apple TV, AirPlay speaker); UI word | "receiver" in `AIRPLAY_2_SPEC.md`, same thing in protocol language |
| Sender | VulpiCast itself, the AirPlay client that streams | a speaker |
| Active group | the speakers currently selected in the tray menu; VulpiCast streams to all of them | an AirPlay or Home app room/group set up on Apple devices |
| Windows audio output | the Windows playback device whose sound VulpiCast captures (WASAPI loopback); "System default" follows the Windows default | the speaker VulpiCast streams to |
| Streaming mode | buffer and latency level (Real-time, Normal, Buffered, Custom) | stream type or codec (`StreamType`, ALAC/AAC) |
| Transient pairing | HomeKit pairing without a stored long-term key, used instead of MFi authentication | pair-setup with PIN, MFi |
| Side branch | the Raspberry Pi and Linux crates (`airplay-tui`, `airplay-bluetooth`) | the Windows product |
