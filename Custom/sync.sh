#!/bin/bash
# 把上游 ones20250/Openwrt-AX6600 同步到本仓库（不含 .github/workflows、README.md、Custom/），再套用自定义
set -euo pipefail
cd "$(dirname "$0")/.."
UP_REPO=ones20250/Openwrt-AX6600
TMP=$(mktemp -d)
git clone --depth=1 "https://github.com/$UP_REPO.git" "$TMP/up"
rsync -a --delete \
	--exclude='/.git/' --exclude='/.github/workflows/' --exclude='/Custom/' --exclude='/README.md' \
	"$TMP/up/" ./
git -C "$TMP/up" rev-parse HEAD > Custom/upstream.sha
rm -rf "$TMP"
bash Custom/apply.sh
