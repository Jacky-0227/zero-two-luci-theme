#!/bin/sh
set -eu

project_dir=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd)
. "$project_dir/theme-lib.sh"

require_base_theme
if grep -Fq '/* ZERO_TWO_THEME_BEGIN */' "$THEME_CSS"; then
    die 'Remove the old private overlay with its original uninstall script first.'
fi

for file in $asset_names; do
    [ -s "$project_dir/assets/$file" ] || die "Missing package asset: $file"
done
[ "$(head -n 1 "$project_dir/theme.css")" = '/* ZERO_TWO_LUCI_BEGIN */' ] &&
[ "$(tail -n 1 "$project_dir/theme.css")" = '/* ZERO_TWO_LUCI_END */' ] ||
    die 'Invalid theme.css overlay markers.'

new_css=$(mktemp "$THEME_BASE/.zero-two-css.XXXXXX")
trap 'rm -f "$new_css"' 0
trap 'exit 1' HUP INT TERM
strip_overlay > "$new_css" || die 'Malformed overlay in cascade.css.'
cat "$project_dir/theme.css" >> "$new_css"
chmod 644 "$new_css"

mkdir -p "$THEME_ASSETS"
for file in $asset_names; do
    cp "$project_dir/assets/$file" "$THEME_ASSETS/$file"
    chmod 644 "$THEME_ASSETS/$file"
done
mv -f "$new_css" "$THEME_CSS"
printf '%s\n' 'Zero Two overlay installed. Hard-refresh LuCI in your browser.'
