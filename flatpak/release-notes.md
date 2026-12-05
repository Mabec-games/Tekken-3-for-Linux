### Tekken 3 for Linux — Flatpak (x86_64)

Download `Tekken_3_for_Linux-x86_64.flatpak` from this release's assets.

This is an alternative to the AppImage for Bazzite, older Debian installations, and other distributions where the AppImage fails with `GLIBC_2.43 not found` from `libSDL3.so.0`.

The Flatpak uses SDL2 and the separately installed Freedesktop Platform 26.08 runtime. Its C/C++ libraries, including glibc, come from that runtime rather than the host distribution. You do not need to replace your system glibc. SDL2 alone is not the compatibility fix: building and running against the Flatpak runtime removes the host-library mismatch.

The build has been tested on CachyOS with steady 60 FPS gameplay and a working gamepad. Bazzite and Debian hardware testing is still welcome; identical performance on every system is not guaranteed.

With Flatpak installed, run these commands from the folder containing the downloaded bundle:

```bash
flatpak remote-add --user --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
flatpak install --user flathub org.freedesktop.Platform//26.08
flatpak install --user ./Tekken_3_for_Linux-x86_64.flatpak
flatpak run tekken3.for.linux
```

Use your own Tekken 3 disc dump and keep the CUE and its referenced BIN tracks together. Assign your gamepad to Player 1 in the launcher's Play screen; a player assigned to Keyboard will use keyboard input.
