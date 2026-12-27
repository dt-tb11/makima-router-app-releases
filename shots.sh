#!/bin/bash
set -x
mkdir -p shots
adb install -r app.apk || exit 1
PKG=com.makima.routernas
for page in overview devices network wifi game nas transfer plugins routerai system settings drawer; do
  adb shell am force-stop $PKG
  adb shell am start -n $PKG/.MainActivity --es smoke_page $page
  sleep 6
  adb exec-out screencap -p > shots/$page.png
  adb shell input swipe 540 1800 540 700 400
  sleep 2
  adb exec-out screencap -p > shots/${page}_scroll.png
done
adb shell am force-stop $PKG
adb shell am start -n $PKG/.MainActivity --es smoke_page overview --es smoke_theme makima
sleep 6
adb exec-out screencap -p > shots/overview_makima.png
adb shell am force-stop $PKG
adb shell am start -n $PKG/.MainActivity --es smoke_page settings --es smoke_theme makima
sleep 6
adb exec-out screencap -p > shots/settings_makima.png
adb logcat -d | grep -iE "MakimaSmoke|AndroidRuntime|FATAL" > shots/logcat.txt || true
ls -la shots
