#!/usr/bin/env bash
# Reproduce the Android 7/8 native libs for PattNG 2.4.7-P85 from pristine
# public release assets, then place them into the checked-out source tree.
# Usage: bash prep-native.sh <src-dir>   (src-dir = official PattNG checkout,
# patch already applied). Downloads land in ./.native-dl
set -euo pipefail

SRC="${1:?usage: prep-native.sh <src-dir>}"
DL=".native-dl"
mkdir -p "$DL"

OFFICIAL_APK_URL="https://github.com/patterniha/PattNG/releases/download/2.4.7-P85/PattNG_2.4.7-P85_universal.apk"
OFFICIAL_APK_SHA="35746815bf0f5c1284e934422cd1f8da2a864d45493489ca1c7b7fc8382674df"
AAR_URL="https://github.com/patterniha/AndroidLibXrayLite/releases/download/v26.12.23/libv2ray.aar"
AAR_SHA="3021b4fb8a7770cf3947e15c414e682cf076e365db3c891cd151aeb3d1bf4635"
P84_APK_URL="https://github.com/Helmon-Dtn/PattNG-7Plus/releases/download/v2.4.7-P84/PattNG_2.4.7-P84_universal.apk"
P84_APK_SHA="fa103b2a23796fbd854c2aa16c8ddf8c7402e7ba93e0571ef11d7b2f9b856df9"

fetch() { # url sha outfile
  if [ ! -f "$3" ]; then
    curl -fL --retry 3 -o "$3" "$1"
  fi
  echo "$2  $3" | sha256sum -c -
}

fetch "$OFFICIAL_APK_URL" "$OFFICIAL_APK_SHA" "$DL/PattNG_2.4.7-P85_universal_official.apk"
fetch "$AAR_URL"          "$AAR_SHA"          "$DL/libv2ray.aar"
fetch "$P84_APK_URL"      "$P84_APK_SHA"      "$DL/PattNG_2.4.7-P84_universal.apk"

LIBS="$SRC/V2rayNG/app/libs"
ASSETS="$SRC/V2rayNG/app/src/main/assets"
mkdir -p "$LIBS" "$ASSETS"
cp "$DL/libv2ray.aar" "$LIBS/libv2ray.aar"

python3 "$(dirname "$0")/fix_pack_p85_ci.py" \
  "$DL/PattNG_2.4.7-P85_universal_official.apk" \
  "$DL/libv2ray.aar" \
  "$DL/PattNG_2.4.7-P84_universal.apk" \
  "$LIBS" \
  "$ASSETS"

echo "== staged native libs =="
find "$LIBS" -type f | sort
