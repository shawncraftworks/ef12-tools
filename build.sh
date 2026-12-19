#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
bt="${BT:-${ANDROID_HOME:-}/build-tools/34.0.0}"
api="${API:-${ANDROID_HOME:-}/platforms/android-34/android.jar}"
: "${BUNDLETOOL:?Set BUNDLETOOL to the bundletool-all JAR path}"
out=$(mktemp -d "$PWD/out.XXXXXX")
mkdir -p "$out/classes" "$out/base/dex" "$out/base/manifest"
"$bt/aapt2" compile --dir src/res -o "$out/res.zip"
for mode in binary proto; do
  flag=()
  if [[ $mode = proto ]]; then flag=(--proto-format); fi
  "$bt/aapt2" link "${flag[@]}" -I "$api" --manifest src/AndroidManifest.xml -o "$out/$mode.apk" "$out/res.zip"
done
if [[ -n "${ECJ:-}" ]]; then
  java -jar "$ECJ" -1.8 -proc:none -encoding UTF-8 -bootclasspath "$api" -d "$out/classes" src/Main.java
else
  javac -encoding UTF-8 -source 8 -target 8 -bootclasspath "$api" -d "$out/classes" src/Main.java
fi
"$bt/d8" --lib "$api" --min-api 26 --output "$out/base/dex" "$out"/classes/local/ef12/tools/*.class
(cd "$out/base/dex" && zip -q "$out/binary.apk" classes.dex)
"$bt/zipalign" -f 4 "$out/binary.apk" "$out/unsigned.apk"
unzip -qo "$out/proto.apk" -d "$out/base"
mv "$out/base/AndroidManifest.xml" "$out/base/manifest/"
(cd "$out/base" && zip -qr "$out/base.zip" manifest dex res resources.pb)
java -jar "$BUNDLETOOL" build-bundle --modules="$out/base.zip" --output="$out/unsigned.aab"
java -jar "$BUNDLETOOL" validate --bundle="$out/unsigned.aab"
echo "$out"
