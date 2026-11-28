# Shared POSIX sh code for installing and removing the static overlay.
THEME_BASE=/www/luci-static/openwrt2020
THEME_CSS="$THEME_BASE/cascade.css"
THEME_ASSETS="$THEME_BASE/zero-two-luci"

asset_names='logo.svg logo.png
zero-two-openwrt-background.jpg zero-two-dashboard-banner.jpg
zero-two-sidebar-portrait.jpg zero-two-network-banner.jpg
zero-two-firewall-banner.jpg zero-two-system-banner.jpg
zero-two-openclash-banner.jpg zero-two-passwall2-banner.jpg
zero-two-recovery-banner.jpg zero-two-mobile-login.jpg'

die() {
    printf '%s\n' "$*" >&2
    exit 1
}

require_base_theme() {
    [ -f /etc/openwrt_release ] || die 'Run this script on OpenWrt or FriendlyWrt.'
    [ -s "$THEME_CSS" ] || die 'The OpenWrt 2020 LuCI theme is required.'
}

# Preserve the upstream stylesheet and refuse malformed overlay markers.
strip_overlay() {
    awk '
        $0 == "/* ZERO_TWO_LUCI_BEGIN */" {
            if (inside) exit 1
            inside = 1
            next
        }
        $0 == "/* ZERO_TWO_LUCI_END */" {
            if (!inside) exit 1
            inside = 0
            next
        }
        !inside { print }
        END { if (inside) exit 1 }
    ' "$THEME_CSS"
}
