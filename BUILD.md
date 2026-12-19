# Build from source

Use Bash, JDK 17 or 21, zip, unzip, Android SDK Platform 34, Build Tools 34.0.0 and [bundletool 1.18.2](https://github.com/google/bundletool/releases/tag/1.18.2). Set ANDROID_HOME to the SDK folder and BUNDLETOOL to the absolute bundletool-all JAR path. No Gradle or Android app dependencies are required.

```sh
bash build.sh
```

The printed out.* directory contains unsigned.apk and unsigned.aab. Optional ECJ points to the Eclipse compiler JAR (3.33.0 used for this package). API and BT override the android.jar path and Build Tools directory. Use apksigner for APKs and jarsigner for upload bundles. Use your own private keys outside the source folder. Never commit a keystore or password. A different signing key prevents in-place upgrades of the same package.
