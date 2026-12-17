#!/bin/sh
# Install desktop launchers and matching icons into a prefix or package root.
set -eu
root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
destination="${DESTDIR:-}${PREFIX:-/usr/local}"
install -Dm644 "$root/data/icons/kanslokartan.svg" "$destination/share/icons/hicolor/scalable/apps/kanslokartan.svg"
install -Dm644 "$root/data/icons/se.danielnylander.kanslokartan.svg" "$destination/share/icons/hicolor/scalable/apps/se.danielnylander.kanslokartan.svg"
install -Dm644 "$root/data/kanslokartan.desktop" "$destination/share/applications/kanslokartan.desktop"
install -Dm644 "$root/data/se.danielnylander.kanslokartan.desktop" "$destination/share/applications/se.danielnylander.kanslokartan.desktop"
