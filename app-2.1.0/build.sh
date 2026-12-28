#!/usr/bin/env bash
# Build reproduzível do CrediFlow 2.1.0 (fonte própria, sem Gradle).
# Gera APK unsigned em ../CrediFlow-v2.1.0-build210-unsigned.apk
set -euo pipefail
cd "$(dirname "$0")"
TOOLS=../tools
BT=$TOOLS/bt/android-14
AJAR=$TOOLS/platform/android-35/android.jar
export JAVA_HOME=$PWD/$TOOLS/jdk
export PATH=$JAVA_HOME/bin:$PATH

# Config.java gerado a partir de api-config.txt (BASE/KEY publishable do app)
BASE=$(grep '^BASE=' api-config.txt | cut -d= -f2-)
KEY=$(grep '^KEY=' api-config.txt | cut -d= -f2-)
mkdir -p src/br/com/guerravpn/crediflow/app build/classes build/dex build/res
cat > src/br/com/guerravpn/crediflow/app/Config.java <<EOF
package br.com.guerravpn.crediflow.app;
/** Gerado por build.sh a partir de api-config.txt — não editar à mão. */
public final class Config {
    public static final String BASE = "$BASE";
    public static final String KEY = "$KEY";
}
EOF

# recursos + manifesto
$BT/aapt2 compile --dir res -o build/res.zip
$BT/aapt2 link -o build/app-unsigned.apk -I $AJAR --manifest AndroidManifest.xml \
    --min-sdk-version 26 --target-sdk-version 35 --version-code 210 --version-name 2.1.0 \
    build/res.zip

# Java -> class -> dex
find src -name '*.java' > build/sources.txt
javac -encoding UTF-8 -source 17 -target 17 -cp $AJAR -d build/classes @build/sources.txt
$BT/d8 --lib $AJAR --min-api 26 --output build/dex $(find build/classes -name '*.class')

# empacota classes.dex no APK e alinha
cd build/dex && zip -q ../app-unsigned.apk classes.dex && cd ../..
$BT/zipalign -f -p 4 build/app-unsigned.apk ../CrediFlow-v2.1.0-build210-unsigned.apk

echo "OK: ../CrediFlow-v2.1.0-build210-unsigned.apk"
$BT/aapt dump badging ../CrediFlow-v2.1.0-build210-unsigned.apk | head -2
unzip -tq ../CrediFlow-v2.1.0-build210-unsigned.apk
sha256sum ../CrediFlow-v2.1.0-build210-unsigned.apk
