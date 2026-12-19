#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
bash assemble.sh
mkdir -p .cache
(
 cd .cache
 fetch(){ if [ ! -f "$1" ]; then curl -fLsS --retry 3 "$2" -o "$1.tmp"; mv "$1.tmp" "$1"; fi; }
 fetch ecj.jar https://repo.maven.apache.org/maven2/org/eclipse/jdt/ecj/3.39.0/ecj-3.39.0.jar
 fetch android.jar https://repo.maven.apache.org/maven2/com/google/android/android/4.1.1.4/android-4.1.1.4.jar
 fetch apktool.jar https://bitbucket.org/iBotPeaches/apktool/downloads/apktool_2.11.1.jar
 fetch build.zip https://dl.google.com/android/repository/build-tools_r35_linux.zip
 sha256sum -c ../tools/checksums
 unzip -oq build.zip
)
export PATH="$PWD/.cache/android-15:$PATH"
mkdir -p out
work=$(mktemp -d "$PWD/out/build.XXXXXXXX")
trap 'rm -rf "$work"' EXIT
mkdir "$work/java" "$work/dex"
java -jar .cache/ecj.jar -proc:none -8 -cp .cache/android.jar:tools/compile-only.jar -d "$work/java" src/*.java
d8 --min-api 26 --output "$work/dex" "$work"/java/tw/shiftcard/clock/*.class
java -jar .cache/apktool.jar b -f app -o "$work/base.apk"
(cd "$work/dex"; mv classes.dex classes2.dex; zip -q ../base.apk classes2.dex)
for arch in arm64 universal; do
 cp "$work/base.apk" "$work/pack.apk"
 if [ "$arch" = arm64 ];then zip -q -d "$work/pack.apk" 'lib/armeabi*' 'lib/x86*';fi
 file="out/ShiftCard-$arch-unsigned.apk"
 zipalign -f -P 16 4 "$work/pack.apk" "$file"
 if [[ -n "${SHIFT_KEYSTORE:-}" ]]; then
  apksigner sign --ks "$SHIFT_KEYSTORE" --ks-pass "file:${SHIFT_PASS_FILE:?set SHIFT_PASS_FILE}" --out "out/ShiftCard-$arch.apk" "$file"
  file="out/ShiftCard-$arch.apk"
  apksigner verify --print-certs "$file"
 fi
 zipalign -c -P 16 4 "$file"
 unzip -tq "$file"
 aapt dump badging "$file" | grep -E 'package:|native-code|launchable'
done
