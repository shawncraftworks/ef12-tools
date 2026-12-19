<p align="center"><img src="docs/shawn-craft-works.png" width="370" alt="SHAWN CRAFT WORKS"></p>

# EF-12 Tools 日本語ガイド

[**Android TV用 APK をダウンロード**](downloads/EF12-Tools-1.1.apk?raw=true)  ·  [SHA-256](SHA256SUMS)

同じ実機で v1.1 のインストールと起動を確認しました。[アプリを導入せずに試す手順](README.md#direct-adb-alternative)もあります。

[English](README.md) · [プライバシー](PRIVACY.md)

EF-12 本体の画質設定をリモコンから開く非公式アプリです。エプソンおよび Amlogic とは提携していません。

国内版 EF-12（Android TV 14）の HDMI 1 で、初版と直接起動コマンドの動作を確認しました。MacBook Air から投影した際の遅延は体感できない程度まで改善しました。改善後のミリ秒数は未測定です。HDMI 2、HDR、再起動後の保持は確認が必要です。

## Macからの導入

1. EF-12 本体と Mac を信頼できる同じネットワークに接続します。外付けのテレビ端末にはインストールしません。
2. 本体の「設定 → デバイス設定 → デバイス情報」でビルドを7回押し、開発者向けオプションでワイヤレスデバッグを有効にします。
3. [GoogleのPlatform Tools](https://developer.android.com/tools/releases/platform-tools)を展開し、署名済みAPKをダウンロードフォルダに置きます。下の IP とポートは画面の値に置き換えます。pair はペア設定コードと同じ画面、connect はワイヤレスデバッグの親画面の番号を使います。ペア設定済みなら pair は不要です。

```sh
cd ~/Downloads/platform-tools
./adb pair IP:PAIR_PORT
./adb connect IP:CONNECT_PORT
./adb devices
./adb install -r ~/Downloads/EF12-Tools-1.1.apk
```

4. ホームのアプリ一覧で EF-12 Tools を選びます。見つからない場合は `./adb shell am start -n local.ef12.tools/.Main` で起動できます。
5. 使用中の端子を選び、Picture Mode SDR で元の設定を控え、game を選択します。入力を同じ HDMI に戻して操作感を確認します。比較するときは standard に切り替えます。
6. 設定後はワイヤレスデバッグをオフにしてください。通常の利用に Mac は不要です。

「game」がない場合は端子を再確認し、1080p SDR で設定画面をいったん閉じてから開き直してください。本体のバージョンによっては利用できません。権限変更や初期化は不要です。

元に戻すには控えた画質モードを選びます。アプリを削除しても画質設定は戻りません。アプリの削除は本体の設定から、または `./adb uninstall local.ef12.tools` で行えます。

[着想のきっかけとなった投稿](https://www.reddit.com/r/projectors/comments/1ygayw3/)に感謝します。
