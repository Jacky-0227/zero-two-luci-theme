#!/bin/sh
set -eu

project_dir=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd)
. "$project_dir/theme-lib.sh"

require_base_theme
[ "$(grep -Fxc '/* ZERO_TWO_LUCI_BEGIN */' "$THEME_CSS")" = 1 ] ||
    die 'Expected one overlay start marker.'
[ "$(grep -Fxc '/* ZERO_TWO_LUCI_END */' "$THEME_CSS")" = 1 ] ||
    die 'Expected one overlay end marker.'
strip_overlay >/dev/null || die 'Malformed overlay in cascade.css.'
for file in $asset_names; do
    [ -s "$THEME_ASSETS/$file" ] || die "Missing installed asset: $file"
done
printf '%s\n' 'Overlay files and stylesheet markers verified.'
