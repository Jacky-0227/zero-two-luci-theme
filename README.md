# Zero Two LuCI Theme

[简体中文](README.zh-CN.md)

A dark LuCI overlay for the NanoPi R4S setup running FriendlyWrt 25.12. It adds a navy, rose and cyan palette, page-specific illustrations, mobile layouts and keyboard focus styles to OpenWrt 2020.

![Dashboard illustration included with the theme](assets/zero-two-dashboard-banner.jpg)

## Compatibility

- The original overlay was used on FriendlyWrt / OpenWrt 25.12.5 with `luci-theme-openwrt-2020`. The public installer expects that package's `/www/luci-static/openwrt2020/cascade.css`. A theme with a different base path, including Footstrap, is outside this release's compatibility scope.
- OpenClash and PassWall2 receive styling when installed. They are optional.
- Use a modern browser with CSS `:has()` support.

## Install

1. Install and select the **OpenWrt 2020** theme in LuCI first. On an APK-based 25.12 system with matching configured package feeds, the package is `luci-theme-openwrt-2020`.
2. Download the [release source archive](https://github.com/Jacky-0227/zero-two-luci-theme/releases/latest) and copy its extracted directory to your router. Keep the files and the `assets/` directory together.
3. Open a router shell, change to the uploaded directory and run:

```sh
sh install.sh
sh verify.sh
```

Reload LuCI with a hard refresh. The installer updates the stylesheet and copies assets into its own `zero-two-luci/` subdirectory. Your chosen LuCI language is preserved. For a router that still has the earlier private overlay, remove that version with its original uninstall script before installing this release.

## Remove or reapply

```sh
sh uninstall.sh
```

Removal strips the marked CSS overlay and removes its named assets. The underlying OpenWrt 2020 stylesheet remains in place. If a base theme package upgrade replaces the stylesheet, run the installer again after confirming the package still uses the expected path. This is a LuCI theme package installed on an existing system.

## Credits and license

Thanks to FriendlyElec for the original [FriendlyWrt firmware for NanoPi R4S](https://wiki.friendlyelec.com/wiki/index.php/NanoPi_R4S). The overlay relies on its base [LuCI OpenWrt 2020 theme](https://github.com/openwrt/luci/tree/openwrt-25.12/themes/luci-theme-openwrt-2020), which retains its upstream Apache-2.0 license.

The overlay CSS, shell scripts and documentation use the [MIT license](LICENSE). Assets in `assets/` are outside that code license. The repository includes the overlay and its assets for installation on your existing router.
