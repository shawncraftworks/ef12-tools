![EF-12 Tools](ef12-tools-banner.png)

# EF-12 Tools

[**Download EF-12 Tools 1.1 for Android TV**](downloads/EF12-Tools-1.1.apk?raw=true)  ·  [SHA-256](SHA256SUMS)

[Windows setup](#windows-setup) · [Try it without installing the APK](#direct-adb-alternative) · [日本語](README.ja.md) · [Build](BUILD.md) · [Privacy](PRIVACY.md)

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

## Windows setup

The same Android TV APK works on the EF-12 regardless of whether you set it up from Windows or macOS. You do not need a Windows APK or Android Studio. Windows 10/11 users can install it with Google's official ADB for Windows.

1. Download the Windows ZIP from [Google Platform Tools](https://developer.android.com/tools/releases/platform-tools), extract it, and download [EF-12 Tools 1.1](downloads/EF12-Tools-1.1.apk?raw=true). Copy the APK into the extracted `platform-tools` folder.
2. On the EF-12, enable developer options by pressing Build seven times under Device Preferences → About, then enable Wireless debugging on a trusted network. Keep the PC and projector on the same network.
3. Open the extracted `platform-tools` folder in File Explorer, type `powershell` in its address bar, and press Enter. Run these commands, replacing IP:PAIR_PORT and IP:CONNECT_PORT with the addresses shown on the projector. Enter the pairing code when prompted; skip pairing if already paired.

```powershell
.\adb.exe pair IP:PAIR_PORT
.\adb.exe connect IP:CONNECT_PORT
.\adb.exe devices
.\adb.exe -s IP:CONNECT_PORT install -r .\EF12-Tools-1.1.apk
```

The pairing screen's port and Wireless debugging main screen's port can differ. Confirm the projector is listed as `device`, not `offline` or `unauthorized`. The `-s` option targets the specified projector even if another Android device is connected.

4. On the projector, open EF-12 Tools and follow steps 3–4 in [Install and use](#install-and-use). Select game manually and remember the original mode.

### Optional Windows helper

Download and extract this repository using Code → Download ZIP. Review [windows/ef12-tools.ps1](windows/ef12-tools.ps1), then open PowerShell in the repository folder. Run:

```powershell
.\windows\ef12-tools.ps1 -AdbPath "C:\path\to\platform-tools\adb.exe"
```

Replace the example path with your actual path. The helper prompts for pairing and connection addresses and offers APK installation, direct HDMI menu shortcuts, launch, uninstall, and disconnect. It never chooses a picture mode automatically. The APK defaults to the repository's downloads folder; if needed, specify `-ApkPath "C:\path\to\EF12-Tools-1.1.apk"`.

If PowerShell blocks scripts, use the manual ADB commands above rather than weakening your execution policy. The helper has not yet been tested on a physical Windows PC and EF-12; please report your results.

## Direct ADB alternative

With your source connected, run one command. These commands open a menu. HDMI 1 maps to hardware ID 5 and HDMI 2 to 6 on the tested unit.

```sh
./adb shell am start -n com.droidlogic.tv.extras/.pqsettings.PictureModeActivity --ei tv_current_device_id 5
./adb shell am start -n com.droidlogic.tv.extras/.pqsettings.PictureModeActivity --ei tv_current_device_id 6
```

On Windows, open PowerShell in platform-tools and run the corresponding command (replace IP:CONNECT_PORT):

```powershell
.\adb.exe -s IP:CONNECT_PORT shell am start -n com.droidlogic.tv.extras/.pqsettings.PictureModeActivity --ei tv_current_device_id 5
.\adb.exe -s IP:CONNECT_PORT shell am start -n com.droidlogic.tv.extras/.pqsettings.PictureModeActivity --ei tv_current_device_id 6
```

If the app is absent from the launcher, run `./adb shell am start -n local.ef12.tools/.Main`. If game is missing, check the port, use 1080p SDR, close the previous menu with Back and try again. If the menu is unavailable, the firmware may differ. Do not change system permissions.

Uninstall with `./adb uninstall local.ef12.tools`. Restore the picture mode first if desired. Removing this shortcut does not restore projector settings.

## Feedback

Report model, region, Android version, input, SDR/HDR, visible modes and whether the setting survives a restart. Remove serial numbers, pairing codes and network addresses. Credit to the [original community report](https://www.reddit.com/r/projectors/comments/1ygayw3/) for the lead.
