#!/bin/bash
set -e
echo "🚀 Building Flutter APK..."
flutter clean
flutter pub get
flutter build apk --release
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
APK_NAME="weather_app_${TIMESTAMP}.apk"
cp build/app/outputs/flutter-apk/app-release.apk "./${APK_NAME}"
echo "✅ APK siap: ${APK_NAME}"