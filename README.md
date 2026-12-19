![EF-12 Tools](ef12-tools-banner.png)

# EF-12 Tools 1.1

**English** · [日本語](README.ja.md) · [APK](downloads/EF12-Tools-1.1.apk?raw=true) · [SHA-256](SHA256SUMS) · [Build](BUILD.md) · [Privacy](PRIVACY.md)

Open the Epson EF-12’s HDMI picture menu with the remote. This unofficial app runs on the projector. You choose the picture mode yourself. Once setup is complete, you can disconnect the computer.

**First time here?** Prepare the projector below, then follow either [Mac](#mac) or [Windows](#windows-setup). You can also [try the menu without installing the app](#direct-adb-alternative).

## 1. Prepare the EF-12 (Mac and Windows)

1. Connect the computer and EF-12 to the same trusted Wi-Fi network. Open the projector’s own Android TV home screen, even if you normally use a streaming stick.
2. On the remote, go to **Settings → Device Preferences → About**. Scroll toward the bottom to find **Build**. Menu names may vary by firmware.
3. **Highlight Build and press OK seven times** until you see a developer confirmation. If already enabled, continue. You do this entirely with the remote.
4. Return to Device Preferences. Open **Developer options → Wireless debugging**, turn it on, confirm the network if prompted and open the details screen.

### Which number goes where?

| Action | Where to look on the EF-12 | Example |
|---|---|---|
| Register this computer (`pair`) | Open “Pair device with pairing code” | `192.168.1.50:37123` |
| Connect (`connect`) | Go back one screen to “IP address & port” under Wireless debugging | `192.168.1.50:40567` |

**Replace the example addresses below with the values on your projector.** The number after the colon is the port. It can differ between screens. The six-digit pairing code is separate. Enter it only when prompted on the computer.

## 2. Connect from your computer

Download and extract the ZIP for your operating system from [Google Platform Tools](https://developer.android.com/tools/releases/platform-tools). It contains ADB, a tool for controlling the projector from your computer. Android Studio is optional. To install the app, download the [APK](downloads/EF12-Tools-1.1.apk?raw=true) and place it **inside the extracted platform-tools folder**. Both operating systems use the same APK.

### Mac

Open Terminal. If you extracted the folder in Downloads, run the command below. Otherwise type `cd` followed by a space, drag the folder into Terminal and press Return.

```sh
cd ~/Downloads/platform-tools
```


**1. Pair once.** Keep the pairing screen open. Run this command and enter the six-digit code when prompted.

```sh
./adb pair 192.168.1.50:37123
```

**2. Connect.** Go back to the main Wireless debugging screen and use its address. Run one line at a time. Check that the address appears with the status `device`.

```sh
./adb connect 192.168.1.50:40567
./adb devices
```

**3. Install.** To skip the APK, jump to [direct ADB](#direct-adb-alternative). Otherwise use the same address as step 2 after `-s`. When you see `Success`, go to [picture settings](#picture).

```sh
./adb -s 192.168.1.50:40567 install -r ./EF12-Tools-1.1.apk
```

### Windows setup

In Windows 10/11, open the folder containing `adb.exe` in File Explorer. Type `powershell` in the address bar and press Enter.

**1. Pair once.** Keep the pairing screen open. Run this command and enter the six-digit code when prompted.

```powershell
.\adb.exe pair 192.168.1.50:37123
```

**2. Connect.** Go back to the main Wireless debugging screen and use its address. Run one line at a time. Check that the address appears with the status `device`.

```powershell
.\adb.exe connect 192.168.1.50:40567
.\adb.exe devices
```

**3. Install.** To skip the APK, jump to [direct ADB](#direct-adb-alternative). Otherwise use the same address as step 2 after `-s`. When you see `Success`, go to [picture settings](#picture).

```powershell
.\adb.exe -s 192.168.1.50:40567 install -r .\EF12-Tools-1.1.apk
```

#### Optional Windows helper

As an alternative to the manual steps, use **Code → Download ZIP** on GitHub and extract the repository. Review the [script](windows/ef12-tools.ps1). Open PowerShell in the folder containing both `windows` and `downloads`. Replace the example path with your actual path.

```powershell
.\windows\ef12-tools.ps1 -AdbPath "C:\path\to\platform-tools\adb.exe"
```

Follow the prompts to pair and connect. The helper supports installation, HDMI menus, launching, uninstalling and disconnecting. It uses the APK in `downloads` by default. Use `-ApkPath` for another location. The helper has not been tested with a physical Windows PC and EF-12. If PowerShell blocks it, use the manual steps above and keep your execution policy unchanged.

### Direct ADB alternative

Complete steps 1 and 2 for your OS above. Connect your source and select its HDMI input. Replace the address after `-s` with your connection address. **Run only the line for your OS and input.** The final 5 or 6 is the internal input ID. Once the menu opens, continue at step 2 of the next section.

**Mac · HDMI 1**

```sh
./adb -s 192.168.1.50:40567 shell am start -n com.droidlogic.tv.extras/.pqsettings.PictureModeActivity --ei tv_current_device_id 5
```


**Mac · HDMI 2**

```sh
./adb -s 192.168.1.50:40567 shell am start -n com.droidlogic.tv.extras/.pqsettings.PictureModeActivity --ei tv_current_device_id 6
```


**Windows · HDMI 1**

```powershell
.\adb.exe -s 192.168.1.50:40567 shell am start -n com.droidlogic.tv.extras/.pqsettings.PictureModeActivity --ei tv_current_device_id 5
```


**Windows · HDMI 2**

```powershell
.\adb.exe -s 192.168.1.50:40567 shell am start -n com.droidlogic.tv.extras/.pqsettings.PictureModeActivity --ei tv_current_device_id 6
```

<a id="picture"></a>

## 3. Choose the picture mode

1. Connect your source. From the EF-12 home screen, open **EF-12 Tools** and choose the HDMI port in use.
2. With an SDR signal, open **Picture Mode SDR**. Write down the current mode, then select **game**. Opening the menu alone leaves the mode unchanged.
3. Return to the same HDMI input and try it. For comparison, repeat with `standard`.
4. When finished, **turn off Wireless debugging** on the projector.

## Troubleshooting and restoring settings

- **ADB command missing** — Extract the ZIP and run commands in the folder containing `adb` on Mac or `adb.exe` on Windows.
- **Cannot connect, offline or unauthorized** — Check that both devices share Wi-Fi. Reconnect with the current port on the main Wireless debugging screen. If the computer is no longer paired, pair again with a fresh code.
- **No game mode** — Check the input, set the source to 1080p SDR, close the menu with Back and reopen it. Availability may vary by firmware. Leave system permissions unchanged.
- **Restore settings** — Select the original mode you recorded. Uninstalling leaves picture settings in place. To remove the app, use Settings → Apps on the projector.

While connected, you can also use ADB. Replace the address and **run only the command you need**. The first line launches the app if missing from Home. The second removes it.

**Mac**

```sh
./adb -s 192.168.1.50:40567 shell am start -n local.ef12.tools/.Main
```

```sh
./adb -s 192.168.1.50:40567 uninstall local.ef12.tools
```


**Windows**

```powershell
.\adb.exe -s 192.168.1.50:40567 shell am start -n local.ef12.tools/.Main
```

```powershell
.\adb.exe -s 192.168.1.50:40567 uninstall local.ef12.tools
```

## Compatibility and feedback

On one Japanese EF-12 running Android TV 14, the direct shortcut and v1.0 worked on HDMI 1. We also confirmed installation and launch of v1.1 on that unit. The owner reported no perceptible lag with a MacBook Air after selecting game. No timing measurements were taken. HDMI 2, HDR, persistence after restart and other firmware versions remain unverified.

In [Issues](https://github.com/shawncraftworks/ef12-tools/issues), include the model, region, Android version, input, SDR/HDR, available modes and behavior after restart. Remove serial numbers, network addresses and pairing codes.

An independent project by SHAWN CRAFT WORKS, unaffiliated with Epson or Amlogic. Thanks to the [original community report](https://www.reddit.com/r/projectors/comments/1ygayw3/) for the lead.
