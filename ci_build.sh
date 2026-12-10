#!/bin/bash
set -e
cd /home/user/hostcwd
SDK=/home/user/.buildozer/android/platform/android-sdk
mkdir -p "$SDK/licenses"
cat > "$SDK/licenses/android-sdk-license" <<'EOF'
8933bad161af4178b1185d1a37fbf41ea5269c55
d56f5187479451eabf01fb78af6dfcb131a6481e
24333f8a63b6825ea9c5514f83c2829b004d1fee
EOF
cat > "$SDK/licenses/android-sdk-preview-license" <<'EOF'
84831b9409646a918e30573bab4c9c91346d8abd
EOF
python3 - <<'PY'
from packaging.version import parse
from buildozer.targets.android import TargetAndroid
TargetAndroid._android_list_build_tools_versions = lambda self: [parse("35.0.0")]
import sys
from buildozer.scripts.client import main
sys.argv = ["buildozer", "android", "debug"]
main()
PY
