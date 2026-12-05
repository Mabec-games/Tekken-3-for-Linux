# Tekken 3 for Linux v1.0.1

Bug-fix release for the AppImage. The Flatpak bundle is the same build that was added to v1.0, which already included the speed and mod fixes below.

## Fixed

- **Slow-motion intro and half-speed gameplay (AppImage).** v1.0 couldn't find the game's executable inside the disc image because it dropped the `TEKKEN3/` folder from the boot path in `SYSTEM.CNF`. Without that file, the game's code ran on a slow fallback path at about 30 FPS. The runtime now reads `TEKKEN3/SLUS_004.02` from the disc, and the log reports `text image guard armed (... disc TEKKEN3/SLUS_004.02)`.
- **Mods rejected even with the correct disc (AppImage).** Each mod package is checked against a fingerprint of the game's executable. Installed builds don't include that file, so v1.0 rejected every package (`package does not target this game/image`), and the game wouldn't start while any mod was selected. The fingerprint now comes from the boot executable on the selected disc, and it's checked before any mod is applied.
- **Updating the AppImage could keep running the old game binary.** The AppImage copies its game binary into `~/.local/share/tekken3/run/` and only replaced that copy when the new binary had a newer file date. The copy is dated when it was made, so anyone who launched v1.0 after these fixes were built would have kept the v1.0 binary after updating. The copy is now replaced whenever its contents differ, and it's written to a temporary file first so an interrupted update can't leave a broken binary.
- **Wrong refresh rate in the log.** The `host panel ... Hz` line printed a meaningless number, for example `2560 Hz` on a 240 Hz display. Only the message was wrong: frame pacing already used the correct rate.
- **Gamepad driver settings.** The controller driver settings (SDL's HIDAPI driver, Xbox and DualSense support, Steam's virtual pad) are now applied before the launcher starts SDL. Before, they were set after SDL had already started, so they did nothing when the game was launched from the launcher.
- **Window title.** The game window is now titled "Tekken 3 for Linux".

## Added

- Flatpak packaging (`flatpak/`) and `scripts/publish-flatpak.sh`.
- The AppImage launch script, tracked at `packaging/appimage/AppRun`.

## Known issues

- The AppImage requires glibc 2.43 or newer. If it fails with `GLIBC_2.43 not found` (Bazzite, older Debian), use the Flatpak instead.

## Upgrading

Replace the old AppImage with the new one and launch it. Settings, saves and mod choices in `~/.local/share/tekken3/run/` are kept, and the old game binary there is replaced automatically.
