<p align="center"><img src="docs/shawn-craft-works.png" width="370" alt="SHAWN CRAFT WORKS"></p>

# EF-12 Tools

[**Download EF-12 Tools 1.1 for Android TV**](downloads/EF12-Tools-1.1.apk?raw=true)  ·  [SHA-256](SHA256SUMS)

[Try it without installing the APK](#direct-adb-alternative) · [日本語](README.ja.md) · [Build](BUILD.md) · [Privacy](PRIVACY.md)

An independent Android TV utility by SHAWN CRAFT WORKS. Open the EF-12's own picture menu with the correct HDMI input ID using the remote. Choose the picture mode yourself. The app never applies a preset on launch.

**Compatibility.** The original shortcut and v1.0 worked on one Japanese EF-12 running Android TV 14. Version 1.1 was installed and launched on that unit. The owner reported no perceptible lag on HDMI 1 with a MacBook Air after selecting game. No instrumented measurement is available. HDMI 2, HDR, firmware differences and persistence after restart need separate verification. This project is independent of Epson and Amlogic.

## Install and use

1. Install on the projector itself. The menus live on the projector, so an external streaming stick cannot provide them. Use a trusted network for wireless debugging.
2. For a manual install, download the signed APK from a trusted release and unpack Google's [Platform Tools](https://developer.android.com/tools/releases/platform-tools). On macOS, open Terminal in platform-tools. Enable developer options by pressing Build seven times under Device Preferences → About. Enable Wireless debugging. Use the pairing screen's address for pair, then the main screen's address for connect. Replace the placeholders below and enter the code only at the prompt. Skip pairing if already paired.

```sh
./adb pair IP:PAIR_PORT
./adb connect IP:CONNECT_PORT
./adb devices
./adb install -r ~/Downloads/EF12-Tools-1.1.apk
```

If ADB reports more than one device, specify the projector with `./adb -s IP:CONNECT_PORT install -r ~/Downloads/EF12-Tools-1.1.apk`.

3. Press Home, open EF-12 Tools, then choose the port used by your source. With an SDR source, go to **Picture Mode SDR**. Note the original selection, choose **game**, then return to the same HDMI input. For comparison, repeat with **standard**. To undo a change, restore the original selection.
4. Disable wireless debugging after setup. No ongoing computer connection is needed. Only change settings you understand.

## Direct ADB alternative

With your source connected, run one command. These commands open a menu. HDMI 1 maps to hardware ID 5 and HDMI 2 to 6 on the tested unit.

```sh
./adb shell am start -n com.droidlogic.tv.extras/.pqsettings.PictureModeActivity --ei tv_current_device_id 5
./adb shell am start -n com.droidlogic.tv.extras/.pqsettings.PictureModeActivity --ei tv_current_device_id 6
```

If the app is absent from the launcher, run `./adb shell am start -n local.ef12.tools/.Main`. If game is missing, check the port, use 1080p SDR, close the previous menu with Back and try again. If the menu is unavailable, the firmware may differ. Do not change system permissions.

Uninstall with `./adb uninstall local.ef12.tools`. Restore the picture mode first if desired. Removing this shortcut does not restore projector settings.

## Feedback

Report model, region, Android version, input, SDR/HDR, visible modes and whether the setting survives a restart. Remove serial numbers, pairing codes and network addresses. Credit to the [original community report](https://www.reddit.com/r/projectors/comments/1ygayw3/) for the lead.
