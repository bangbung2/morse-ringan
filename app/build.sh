#!/usr/bin/env bash
set -euo pipefail
P=/home/user/Dola/chats/38418657770355473
B=$P/.apk-build
SDK=$P/.android-sdk
export JAVA_HOME=$SDK/jdk-17.0.13+11
export PATH=$JAVA_HOME/bin:$PATH
BT=$SDK/build-tools/34.0.0
AJAR=$SDK/platforms/android-34/android.jar

cd "$B"
rm -rf classes classes.dex app-unsigned.apk morse-aligned.apk debug.keystore compiled-res.zip
mkdir -p classes

echo "== 1. javac =="
javac -source 8 -target 8 -cp "$AJAR" -d classes src/com/nux/morse/MainActivity.java src/com/nux/morse/Sound.java

echo "== 2. d8 =="
"$BT/d8" --output . $(find classes -name '*.class') --lib "$AJAR"

echo "== 3a. aapt2 compile res =="
"$BT/aapt2" compile --dir res -o compiled-res.zip

echo "== 3b. aapt2 link =="
"$BT/aapt2" link -I "$AJAR" --manifest AndroidManifest.xml \
  --min-sdk-version 24 --target-sdk-version 34 -o app-unsigned.apk compiled-res.zip

echo "== 4. add assets + dex =="
zip -r -X app-unsigned.apk assets classes.dex >/dev/null

echo "== 5. zipalign =="
"$BT/zipalign" -f 4 app-unsigned.apk morse-aligned.apk

echo "== 6. keystore =="
keytool -genkeypair -keystore debug.keystore -alias k \
  -storepass android -keypass android -keyalg RSA -keysize 2048 \
  -validity 10000 -dname "CN=Morse Ringan" -noprompt

echo "== 7. apksigner =="
"$BT/apksigner" sign --ks debug.keystore --ks-pass pass:android \
  --key-pass pass:android --out "$P/Morse-Ringan.apk" morse-aligned.apk

echo "== verify =="
"$BT/apksigner" verify --print-certs "$P/Morse-Ringan.apk" | head -3
"$BT/aapt2" dump badging "$P/Morse-Ringan.apk" | grep -E "package:|launchable-activity|uses-permission:|sdkVersion|targetSdk"
ls -la "$P/Morse-Ringan.apk"
