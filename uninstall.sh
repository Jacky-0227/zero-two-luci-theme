#!/bin/sh
set -eu

project_dir=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd)
. "$project_dir/theme-lib.sh"

require_base_theme
if grep -Fq '/* ZERO_TWO_LUCI_BEGIN */' "$THEME_CSS" ||
   grep -Fq '/* ZERO_TWO_LUCI_END */' "$THEME_CSS"; then
    new_css=$(mktemp "$THEME_BASE/.zero-two-css.XXXXXX")
    trap 'rm -f "$new_css"' 0
    trap 'exit 1' HUP INT TERM
    strip_overlay > "$new_css" || die 'Malformed overlay in cascade.css.'
    chmod 644 "$new_css"
    mv -f "$new_css" "$THEME_CSS"
fi

for file in $asset_names; do
    rm -f "$THEME_ASSETS/$file"
done
rmdir "$THEME_ASSETS" 2>/dev/null || true
printf '%s\n' 'Zero Two overlay removed. Hard-refresh LuCI in your browser.'
