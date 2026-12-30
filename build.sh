#!/bin/bash
set -euo pipefail
SDK=$(xcrun --sdk iphonesimulator --show-sdk-path)
mkdir -p build/TestApp.app
swiftc -parse-as-library -sdk "$SDK" -target arm64-apple-ios16.0-simulator -o build/TestApp.app/TestApp Sources/AppDelegate.swift -framework UIKit -framework Foundation
cp Info.plist build/TestApp.app/Info.plist
cd build && zip -r TestApp.app.zip TestApp.app
ls -la
