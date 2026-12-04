#!/usr/bin/env bash
# Captures the 8 store screenshots from the REAL app running on a phone or
# emulator, then frames them for the Play Store.
#
#   store_listing/screenshots/capture.sh            # the only attached device
#   store_listing/screenshots/capture.sh <deviceId> # pick one from `flutter devices`
#
# The app runs on throwaway demo data in memory: the data already on the
# device is not read or changed. Raw captures go to screenshots/raw/, framed
# 1080x1920 images to screenshots/framed/.
set -euo pipefail
cd "$(dirname "$0")/../.."

device_args=()
if [[ $# -gt 0 ]]; then device_args=(-d "$1"); fi

flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter drive \
  --driver=test_driver/integration_test.dart \
  --target=integration_test/store_screenshots_test.dart \
  "${device_args[@]}"

if command -v python3 >/dev/null && python3 -c "import PIL" 2>/dev/null; then
  python3 store_listing/screenshots/frame.py
else
  echo "Pillow not found: run 'pip install pillow', then"
  echo "  python3 store_listing/screenshots/frame.py"
fi
