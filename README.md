# AX6600 PURE + PassWall + OpenClash 自动编译

基于 [ones20250/Openwrt-AX6600](https://github.com/ones20250/Openwrt-AX6600) 的 PURE 纯净版，额外集成 PassWall（一代）、OpenClash 和 Argon 主题，不含 Docker。

- `Sync-Upstream`：每天北京时间 04:00 同步上游项目（除工作流外的所有文件），检查上游项目、ImmortalWrt 源码、OpenClash、PassWall、Argon 以及 Custom/ 是否有新提交，有就触发编译。
- `Build-PURE`：编译核心直接调用上游 `WRT-CORE.yml@main`；成功后发布到 Releases，只保留最近 5 个。
- 自定义都在 `Custom/`：`PURE.txt`（追加的 .config）、`packages.sh`（拉插件源码）、`apply.sh`（同步后自动套用）。
- 改了 `Custom/` 会在下一次每日同步时自动编译；想马上编，到 Actions 手动运行 `Sync-Upstream`。

固件默认地址 192.168.10.1，主机名 OWRT。升级选文件名带 `sysupgrade` 的固件。
