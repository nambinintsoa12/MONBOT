#!/bin/bash
set -e
cd /home/user/hostcwd
python3 - <<'PY'
from packaging.version import parse
from buildozer.targets.android import TargetAndroid
TargetAndroid._android_list_build_tools_versions = lambda self: [parse("35.0.0")]
import sys
from buildozer.scripts.client import main
sys.argv = ["buildozer", "android", "debug"]
main()
PY
