# Brief

VulpiCast is a Windows tray app that plays the sound of a Windows PC on HomePods and other AirPlay 2 speakers in
the home network. It is for people without technical background who want their music, browser and every other
program on a better speaker. It works without an account, without ads, without telemetry and without Apple MFi
hardware: HomeKit transient pairing is enough for receivers that advertise feature bit 51 without bit 26. Success
means the speaker appears in the tray menu, sound starts within seconds and keeps playing without crackling.

A Rust workspace holds a reusable AirPlay 2 sender library (crates `airplay-*`: core types, crypto, discovery,
pairing, RTSP, audio, timing, resampler, client) and the Windows app `vulpicast` (crate `homepod-cast`: tray menu,
WASAPI loopback capture, settings window). An Inno Setup installer packages the app. A side branch for Raspberry Pi
and Linux (`airplay-tui`, `airplay-bluetooth`) lives in the same workspace but is not part of the Windows product.
Not part of VulpiCast: receiving AirPlay, video, a macOS or Linux desktop app, any cloud service.

## Where it stands

Released for Windows 10 and 11 (64-bit) through GitHub Releases; the installer is not code-signed yet. There is no
CI: the gates run locally. Direction in `roadmap.md`.
