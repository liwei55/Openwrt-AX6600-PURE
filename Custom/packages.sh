# 由 Scripts/Packages.sh 末尾 source 进来（工作目录：wrt/package，可用 UPDATE_PACKAGE）
UPDATE_PACKAGE "openclash" "vernesong/OpenClash" "master" "pkg"
UPDATE_PACKAGE "argon" "sbwml/luci-theme-argon" "openwrt-25.12"
UPDATE_PACKAGE "passwall" "Openwrt-Passwall/openwrt-passwall" "main" "pkg"

# PassWall 依赖（xray/sing-box/chinadns-ng/geoview 等）：上游只给 PLUS 加这个 feed，这里给 PURE 补上
(
	cd ..
	grep -q "passwall_packages" feeds.conf.default || \
		echo "src-git passwall_packages https://github.com/Openwrt-Passwall/openwrt-passwall-packages" >> feeds.conf.default
	./scripts/feeds update passwall_packages
	./scripts/feeds install -a -p passwall_packages
	echo "passwall_packages(feed) Openwrt-Passwall/openwrt-passwall-packages main $(git -C feeds/passwall_packages rev-parse --short HEAD)" >> "$GITHUB_WORKSPACE/package-versions.txt"
)
