# Zero Two LuCI 主题

[English](README.md)

适用于 NanoPi R4S 上 FriendlyWrt 25.12 的深色 LuCI 覆盖主题。在 OpenWrt 2020 样式基础上加入海军蓝、玫红和青色配色、独立页面插画、手机布局和键盘焦点样式。

![主题自带的状态总览插画](assets/zero-two-dashboard-banner.jpg)

## 兼容性

- 原主题在 FriendlyWrt / OpenWrt 25.12.5 和 `luci-theme-openwrt-2020` 上使用。公开版安装脚本要求基本主题的样式文件位于 `/www/luci-static/openwrt2020/cascade.css`。Footstrap 等使用其他目录的主题不在此版本的适用范围内。
- 装了 OpenClash、PassWall2 时，覆盖样式也会应用到对应页面。这两个插件是可选项。
- 浏览器需要支持 CSS `:has()`。

## 安装

1. 在 LuCI 中先安装并选用 **OpenWrt 2020**。APK 版 25.12 在软件源匹配时可安装 `luci-theme-openwrt-2020`。
2. 下载[发行版源码压缩包](https://github.com/Jacky-0227/zero-two-luci-theme/releases/latest)，把解压后的整个目录上传到路由器，保持脚本和 `assets/` 在一起。
3. 登录路由器终端，进入上传目录，执行：

```sh
sh install.sh
sh verify.sh
```

安装后强制刷新 LuCI 页面。脚本更新样式表，并将图片放到独立的 `zero-two-luci/` 子目录。LuCI 的原有语言设置会保留。如果机器上还装着早期私用版，请先用旧版的卸载脚本移除，再安装公开版。

## 卸载和升级后恢复

```sh
sh uninstall.sh
```

卸载会移除带标记的覆盖样式与本主题登记的素材，保留底层 OpenWrt 2020 样式。底层主题升级覆盖了样式表时，确认兼容路径后可重新运行安装脚本。这是装在现有系统上的 LuCI 主题包。

## 致谢和许可

感谢 FriendlyElec 提供 [NanoPi R4S 原版 FriendlyWrt 固件](https://wiki.friendlyelec.com/wiki/index.php/NanoPi_R4S)。本主题基于固件中的 [LuCI OpenWrt 2020 底层主题](https://github.com/openwrt/luci/tree/openwrt-25.12/themes/luci-theme-openwrt-2020)，上游项目沿用 Apache-2.0 许可。

覆盖 CSS、Shell 脚本和文档采用 [MIT 许可](LICENSE)。`assets/` 中的图片和图形资产不在这个代码许可范围内。仓库提供可安装到现有路由器系统上的样式和素材。
