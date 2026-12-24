# PattNG 2.4.7-P85 for Android 8 — CI build bundle

Builds **PattNG 2.4.7-P85** (official [patterniha/PattNG](https://github.com/patterniha/PattNG),
tag `2.4.7-P85`) with the Android 7/8 compatibility changes from the
[PattNG-7Plus](https://github.com/Helmon-Dtn/PattNG-7Plus) "android7plus" kit,
so it installs and runs on Android 8 phones (the official build requires
Android 10+, `minSdk 29`; this build uses `minSdk 24`).

## What the workflow does

1. Clones official PattNG at tag `2.4.7-P85`.
2. Applies `p85-android8.patch` (minSdk 24, API-level guards, resource moves).
3. Downloads the pristine native cores from public releases (official P85
   universal APK, `libv2ray.aar` v26.12.23, PattNG-7Plus P84 APK for the
   proven hev/compat libs), verifies their SHA-256, and runs
   `fix_pack_p85_ci.py` — the android7plus native surgery (RELR → classic
   REL/RELA, `DT_NEEDED libcompat.so` shim, versym demote).
4. Builds `:app:assemblePlaystoreRelease` with JDK 21, SDK platform 37.1,
   build-tools 37.0.0, NDK 27.2.12479018, signed with an ephemeral CI key.
5. Verifies the APK (minSdk ≤ 26, versionName `2.4.7-P85`, signature,
   zipalign, packaged `libgojni.so` is the surgically fixed copy) and
   publishes it as a workflow artifact and a GitHub Release
   (`PattNG_2.4.7-P85_android8_universal.apk`).

## Install notes

- **Signature differs** from both the official patterniha release and the
  PattNG-7Plus P84 build. Back up your configs and **uninstall any previous
  PattNG** before installing this one.
- On-device test on a real Android 8 phone is still pending — install and
  connect once to confirm before relying on it.

## Credits / license

PattNG by patterniha (fork of v2rayNG by 2dust), android7plus kit by
Helmon-Dtn. GPL-3.0, same as upstream.
