![EF-12 Tools](ef12-tools-banner.png)

# EF-12 Tools 1.1

[English](README.md) · **日本語** · [APK](downloads/EF12-Tools-1.1.apk?raw=true) · [SHA-256](SHA256SUMS) · [Build](BUILD.md) · [Privacy](PRIVACY.md)

Epson EF-12 の HDMI 画質メニューをリモコンで開く非公式アプリです。アプリは EF-12 本体に入れます。画質モードは自分で選びます。設定後はパソコンを外して使えます。

**初めての方**は、まず下の本体設定を行い、[Mac](#mac) または [Windows](#windows-setup) の手順に進んでください。[アプリを入れずに試す](#direct-adb-alternative)こともできます。

## 1. EF-12 本体の準備（Mac・Windows 共通）

1. パソコンと EF-12 を同じ信頼できる Wi-Fi に接続します。外付けのテレビ端末を使っている場合も、EF-12 本体のホーム画面を開いてください。
2. リモコンで **設定 → デバイス設定 → デバイス情報** を開きます。画面下部までスクロールして「ビルド」を探します。表示名はバージョンによって異なります。
3. **「ビルド」にカーソルを合わせ、決定ボタンを7回連続で押します。** 開発者になった旨の表示が出たら完了です。すでに有効なら次へ進みます。ここまでパソコンのコマンドは不要です。
4. 「デバイス設定」に戻り、**開発者向けオプション → ワイヤレスデバッグ** をオンにします。確認が出たら接続先を確認し、詳細画面を開きます。

### どの番号を使う？

| 操作 | EF-12 で見る画面 | 表示例 |
|---|---|---|
| 初回の登録（`pair`） | 「ペア設定コードによるデバイスのペア設定」を開いた画面 | `192.168.1.50:37123` |
| 接続（`connect`） | 1つ戻った「ワイヤレスデバッグ」の「IP アドレスとポート」 | `192.168.1.50:40567` |

**以下の数値は例です。** コロンの後ろがポート番号です。コマンドごとに、該当する画面の IP アドレスとポート番号に置き換えてください。6桁のペア設定コードは別の番号で、パソコンに入力を求められたときだけ使います。

## 2. パソコンから接続する

[Google の Platform Tools](https://developer.android.com/tools/releases/platform-tools) から使用中の OS 用 ZIP をダウンロードし、展開します。中にある ADB はパソコンから EF-12 を操作するツールです。Android Studio は不要です。アプリを入れる場合は [APK](downloads/EF12-Tools-1.1.apk?raw=true) をダウンロードし、展開した **platform-tools フォルダの中**に置いてください。Mac と Windows で同じ APK を使います。

### Mac

「ターミナル」を開きます。ダウンロードに展開した場合は次を実行します。別の場所なら `cd` の後に半角スペースを入れ、フォルダをドラッグして Return を押します。

```sh
cd ~/Downloads/platform-tools
```


**① 初回のみ**　ペア設定コードの画面を開いたまま実行し、求められたら6桁のコードを入力します。

```sh
./adb pair 192.168.1.50:37123
```

**② 接続**　ワイヤレスデバッグの親画面に戻り、そちらのアドレスを使います。1行ずつ実行し、対象のアドレスの横に `device` と出ることを確認します。

```sh
./adb connect 192.168.1.50:40567
./adb devices
```

**③ インストール**　アプリなしで試す場合はここで[直接起動](#direct-adb-alternative)へ進みます。インストールする場合は `-s` の後に②と同じ接続先を指定し、`Success` が出たら[画質設定](#picture)へ進みます。

```sh
./adb -s 192.168.1.50:40567 install -r ./EF12-Tools-1.1.apk
```

<a id="windows-setup"></a>

### Windows

Windows 10/11 のエクスプローラーで `adb.exe` があるフォルダを開き、アドレスバーに `powershell` と入力して Enter を押します。

**① 初回のみ**　ペア設定コードの画面を開いたまま実行し、求められたら6桁のコードを入力します。

```powershell
.\adb.exe pair 192.168.1.50:37123
```

**② 接続**　ワイヤレスデバッグの親画面に戻り、そちらのアドレスを使います。1行ずつ実行し、対象のアドレスの横に `device` と出ることを確認します。

```powershell
.\adb.exe connect 192.168.1.50:40567
.\adb.exe devices
```

**③ インストール**　アプリなしで試す場合はここで[直接起動](#direct-adb-alternative)へ進みます。インストールする場合は `-s` の後に②と同じ接続先を指定し、`Success` が出たら[画質設定](#picture)へ進みます。

```powershell
.\adb.exe -s 192.168.1.50:40567 install -r .\EF12-Tools-1.1.apk
```

#### Windows 用補助スクリプト（任意・実機未検証）

手動操作の代わりに、GitHub の **Code → Download ZIP** でリポジトリを展開し、[スクリプト](windows/ef12-tools.ps1)の内容を確認します。`windows` と `downloads` が並ぶフォルダで PowerShell を開き、パスを実際の保存先に変更して実行します。

```powershell
.\windows\ef12-tools.ps1 -AdbPath "C:\path\to\platform-tools\adb.exe"
```

画面に従ってペア設定と接続を行います。インストール、HDMI メニューの表示、アプリの起動・削除、切断ができます。APK は通常 `downloads` 内のものを使い、別の場所なら `-ApkPath` で指定します。Windows PC と EF-12 の実機組み合わせでは未検証です。実行が制限されたらポリシーは変更せず、上の手動手順を使ってください。

<a id="direct-adb-alternative"></a>

### APK を入れずに画質メニューを開く

上の②まで済ませ、映像機器を接続して使う HDMI 入力に切り替えます。`-s` の後を接続用アドレスに変更し、**自分の OS と端子に合う1行だけ**実行します。末尾の 5 と 6 は端子に対応する内部 ID です。メニューが開いたら次の「画質モードを選ぶ」の手順2に進みます。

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

## 3. 画質モードを選ぶ

1. 映像機器を接続し、EF-12 のホームから **EF-12 Tools** を開いて、使用中の HDMI 端子を選びます。
2. SDR 映像で **Picture Mode SDR** を開き、元の設定を控えてから **game** を選びます。メニューを開くだけでは切り替わりません。
3. 同じ HDMI 入力に戻って操作感を確認します。比較する場合は同じ手順で `standard` を選びます。
4. 作業が終わったら、EF-12 の **ワイヤレスデバッグをオフ** にします。

## 困ったとき・元に戻すとき

- **ADB が見つからない** — ZIP を展開し、Mac は `adb`、Windows は `adb.exe` のあるフォルダで実行してください。
- **接続できない、offline、unauthorized** — 同じ Wi-Fi か確認し、親画面の最新のポートで再接続します。登録がない場合は新しいコードでペア設定し直します。
- **game がない** — 端子を確認し、映像機器の出力を 1080p SDR にして、戻るボタンでメニューを閉じてから開き直します。ファームウェアによっては使えません。システム権限の変更は不要です。
- **元に戻す** — 先に控えた画質モードを選び直します。アプリを削除しても画質設定は残ります。削除は本体の「設定 → アプリ」からも行えます。

ADB 接続中は以下も使えます。接続先を書き換え、**必要な行だけ**実行してください。1行目はアプリ一覧に見当たらない場合の起動、2行目は削除です。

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

## 動作確認とフィードバック

国内版 EF-12（Android TV 14）1台で、HDMI 1 の直接起動と初版の動作、v1.1 のインストールと起動を確認しました。MacBook Air で game 選択後に遅延が体感できない程度になったとの報告があります。数値は未測定です。HDMI 2、HDR、再起動後の設定保持、別ファームウェアは未確認です。

[Issues](https://github.com/shawncraftworks/ef12-tools/issues) には機種、地域、Android バージョン、端子、SDR/HDR、選べたモード、再起動後の状態をお知らせください。シリアル番号、IP アドレス、ペア設定コードは伏せてください。

SHAWN CRAFT WORKS による非公式ツールです。Epson、Amlogic との提携はありません。[着想のきっかけとなった投稿](https://www.reddit.com/r/projectors/comments/1ygayw3/)に感謝します。
