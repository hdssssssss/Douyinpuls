# Douyin Plus 1.0.0 — starter injection project

This repository is a **buildable development scaffold**, not a finished working Douyin modification.
It builds a Theos tweak dylib and packages a rootless DEB for compatible jailbreak environments.
The GitHub Actions workflow uploads build artifacts.

## Target
- App version supplied by user: 41.7.0
- Default bundle identifier: `com.ss.iphone.ugc.Aweme` (VERIFY against the actual IPA's `Payload/*.app/Info.plist`)
- Minimum deployment target: iOS 15.0
- Language: Objective-C / Logos
- UI: UIKit native alerts and views

## Important limitations
1. The exact Douyin 41.7.0 view-controller classes, selectors, player implementation and model fields are not public/stable interfaces. This scaffold deliberately does **not** guess private class names or selectors. Consequently, the interaction confirmation and progress overlay helpers are implemented as reusable components, but are not yet hooked into the live Douyin UI.
2. City-level author IP location can only be shown when the app/platform exposes that data. The plugin does not infer or fabricate a city.
3. Media export accepts a URL supplied by a verified, authorized source and saves the downloaded file to Photos. It does not bypass DRM, access controls, paywalls, or platform restrictions, and does not remove watermarks from protected media.
4. A normal App Store IPA is encrypted and cannot be modified directly. The IPA integration stage requires an authorized, decrypted development/ad-hoc IPA plus valid signing material. Do not upload certificates or provisioning profiles to a public repository.
5. Dylib injection into a re-signed IPA is distinct from a jailbreak tweak. This project currently builds the dylib; IPA injection, load-command editing, entitlement reconciliation and final signing are a separate, device/app-specific stage.

## Build locally
Install Theos and an iOS SDK, then:
```sh
export THEOS="$HOME/theos"
make clean package
```
For a rootless package:
```sh
THEOS_PACKAGE_SCHEME=rootless make clean package
```

## GitHub Actions
Push this project to a private GitHub repository. The workflow `.github/workflows/build.yml` builds the dylib and rootless DEB and uploads them as an Actions artifact.
No Apple signing certificate or IPA is required for this first-stage source build.

## Next required integration inputs
- A legally obtained, decrypted Douyin 41.7.0 IPA for local metadata/class inspection (do not commit it).
- The exact `CFBundleIdentifier` from its `Info.plist`.
- A runtime class/selector trace from the target build for like/follow/favorite and the video player.
- A decision on the IPA signing path and the user's own signing assets.

Never publish a modified copy of Douyin or redistribute proprietary app binaries.
