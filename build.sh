#!/bin/bash
set -euo pipefail
curl -fLsS --retry 3 https://raw.githubusercontent.com/kbl13350/KartSim/d056973adb00a20f17aa816b5738f1d569ac2f13/client/src/game/ghost/ksv-codec.ts -o ksv-codec.ts
node build.mjs
if [[ "${1:-}" == web ]]; then exit 0; fi
app=Payload/Apex.app
mkdir -p "$app"
cp index.html "$app/"
xcrun --sdk iphoneos swiftc -parse-as-library -target arm64-apple-ios17.0 -sdk "$(xcrun --sdk iphoneos --show-sdk-path)" -O Apex.swift -o "$app/Apex"
python3 - <<'PY'
import plistlib
with open('Payload/Apex.app/Info.plist','wb') as out:
 plistlib.dump(dict(CFBundleDisplayName='Apex KSV',CFBundleName='Apex',CFBundleExecutable='Apex',CFBundleIdentifier='local.apex.ksvplayer',CFBundleInfoDictionaryVersion='6.0',CFBundleVersion='1',CFBundleShortVersionString='0.1',CFBundlePackageType='APPL',MinimumOSVersion='17.0',UIDeviceFamily=[1],CFBundleSupportedPlatforms=['iPhoneOS'],LSRequiresIPhoneOS=True,UILaunchScreen={},UISupportedInterfaceOrientations=['UIInterfaceOrientationPortrait','UIInterfaceOrientationLandscapeLeft','UIInterfaceOrientationLandscapeRight']),out)
PY
plutil -lint "$app/Info.plist"
zip -qr Apex-unsigned.ipa Payload
unzip -t Apex-unsigned.ipa
