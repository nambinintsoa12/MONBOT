#!/bin/bash
set -e
cd /home/user/hostcwd
python3 - <<'PY'
import os, glob
from packaging.version import parse
from buildozer.targets.android import TargetAndroid
from buildozer.exceptions import BuildozerException

# Force a real build-tools version (avoid non-existing 38.0.0rc1)
TargetAndroid._android_list_build_tools_versions = lambda self: [parse("35.0.0")]

# sdkmanager can live in cmdline-tools/latest/bin instead of tools/bin
def _sdkmanager_path(self):
    base = self.android_sdk_dir
    candidates = [os.path.join(base, "tools", "bin", "sdkmanager")]
    candidates += sorted(
        glob.glob(os.path.join(base, "cmdline-tools", "*", "bin", "sdkmanager")),
        reverse=True,
    )
    for p in candidates:
        if os.path.isfile(p):
            return p
    raise BuildozerException("sdkmanager not found: " + str(candidates))
TargetAndroid.sdkmanager_path = property(_sdkmanager_path)

# Always accept SDK licenses before any sdkmanager call
orig_sdkmanager = TargetAndroid._sdkmanager
def _sdkmanager(self, *args, **kwargs):
    lic = os.path.join(self.android_sdk_dir, "licenses")
    os.makedirs(lic, exist_ok=True)
    with open(os.path.join(lic, "android-sdk-license"), "w") as f:
        f.write("\n8933bad161af4178b1185d1a37fbf41ea5269c55\n"
                "d56f5187479451eabf01fb78af6dfcb131a6481e\n"
                "24333f8a63b6825ea9c5514f83c2829b004d1fee\n")
    with open(os.path.join(lic, "android-sdk-preview-license"), "w") as f:
        f.write("\n84831b9409646a918e30573bab4c9c91346d8abd\n")
    return orig_sdkmanager(self, *args, **kwargs)
TargetAndroid._sdkmanager = _sdkmanager

import sys
from buildozer.scripts.client import main
sys.argv = ["buildozer", "android", "debug"]
main()
PY
