#!/bin/bash
# 在上游文件上套用自定义（可重复执行）
set -euo pipefail
cd "$(dirname "$0")/.."
cp -f Custom/PURE.txt Config/GENERAL_AX6600_PURE.txt
HOOK='[ -f "$GITHUB_WORKSPACE/Custom/packages.sh" ] && source "$GITHUB_WORKSPACE/Custom/packages.sh"'
grep -qF "Custom/packages.sh" Scripts/Packages.sh || printf '\n# 自定义插件（Custom/apply.sh 自动追加）\n%s\n' "$HOOK" >> Scripts/Packages.sh
