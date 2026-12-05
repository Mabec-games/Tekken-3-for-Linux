# Tekken 3 for Linux v1.0.2

Adds netplay to the Flatpak, and makes the launcher refuse BIOS files and discs it can't run, instead of accepting them and failing later.

## Fixed

- **No netplay in the Flatpak.** The Flatpak was built without netplay, so every session failed with `netplay start failed (-1)` and the LAN Room Code card always said "No local network interfaces found." It now includes netplay and online room codes, the same as the AppImage, which gives systems that can't run the AppImage (glibc 2.43, e.g. Ubuntu 24.04 or Bazzite) a way to play online (#6).
- **Selecting a retail BIOS (`scph1001.bin`) could leave the launcher stuck.** The AppImage and Flatpak only include OpenBIOS, but the launcher accepted a retail BIOS and offered a "Generate & rebuild" step that only works in a source checkout (#3). The launcher now refuses a BIOS it can't run when you pick it, explains why under the BIOS setting in SETTINGS → SYSTEM, and keeps OpenBIOS. A file that isn't a BIOS (for example the wrong size) now shows its reason too; before, the pick was silently ignored.

- **Pausing on King's stage in widescreen hid the fight.** Everything below the pause menu turned into flat sky blue. The game redraws only the top of the screen while paused and keeps the frozen fight below, but the widescreen renderer drew the stage's sky clear over the full height. It now respects the game's clip area, as 4:3 always did.

## Changed

- **Modified discs are refused.** The disc's game executable (`TEKKEN3/SLUS_004.02`) must match the original, because the native code was recompiled from that exact file. The launcher shows **MODIFIED DISC** in the disc status and keeps Play disabled. This applies to every image type the Disc Library accepts (`.cue`, `.bin`, `.iso`, `.chd`). Launches that skip the launcher get the same check and show an error. To change the game, use mod packages in MOD MANAGER instead of editing the disc image.

## Thanks

Thanks to Ali Hamza ([@Ali2041-AI](https://github.com/Ali2041-AI)) for the detailed report in #6. They traced the netplay slowdown to the boot executable lookup on their own (fixed in v1.0.1), and found that the Flatpak had no netplay.

## Upgrading

Replace the AppImage, or install the new Flatpak bundle over the old one. Settings, saves and mod choices are kept. If you had picked a retail BIOS before, the launcher switches back to OpenBIOS.
