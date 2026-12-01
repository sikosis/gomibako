#!/bin/sh

set -eu

app=$1
output_directory=$2

if ! command -v getarch >/dev/null 2>&1 || ! command -v package >/dev/null 2>&1; then
	echo "error: HPKG creation requires Haiku's getarch and package tools" >&2
	exit 1
fi

architecture=$(getarch)
if [ "$architecture" != x86_64 ]; then
	echo "error: gomibako HPKG builds currently support x86_64 Haiku" >&2
	exit 1
fi

version=$(sed -n 's/^[[:space:]]*short_info = "gomibako v\([0-9][0-9.]*\)",$/\1/p' \
	resources/gomibako.rdef)
if [ -z "$version" ]; then
	echo "error: gomibako version is missing from the application resources" >&2
	exit 1
fi

package_name="gomibako-$version-1-$architecture.hpkg"
mkdir -p "$output_directory"
output_directory=$(CDPATH= cd -- "$output_directory" && pwd)
output="$output_directory/$package_name"
if [ -e "$output" ] || [ -L "$output" ]; then
	echo "error: package already exists: $output" >&2
	exit 1
fi

stage=$(mktemp -d "$output_directory/gomibako-hpkg.XXXXXXXX")
trap 'rm -rf "$stage"' EXIT
trap 'exit 1' HUP INT TERM
root="$stage/root"
menu="$root/data/deskbar/menu/Applications"
documentation="$root/documentation/packages/gomibako"
mkdir -p "$root/apps" "$menu" "$documentation"
cp -p "$app" "$root/apps/gomibako"
mimeset -f "$root/apps/gomibako"
ln -s ../../../../apps/gomibako "$menu/gomibako"
cp LICENSE "$documentation/LICENSE"

cat > "$root/.PackageInfo" <<EOF
name gomibako
version $version-1
architecture $architecture
summary "Trash manager for the Haiku Deskbar"
description "Shows the Trash count and offers optional automatic emptying."
vendor "Sikosis"
packager "Sikosis"
copyrights { "©2026 Sikosis + Codex AI" }
licenses { "MIT" }
urls { "https://github.com/sikosis/gomibako" }
provides {
	gomibako = $version
	app:gomibako = $version
}
requires { haiku }
EOF

package create -C "$root" "$stage/$package_name"
mv -n "$stage/$package_name" "$output_directory/"
if [ -e "$stage/$package_name" ]; then
	echo "error: package already exists: $output" >&2
	exit 1
fi
printf 'Created %s\n' "$output"
