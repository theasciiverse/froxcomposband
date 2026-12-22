#!/bin/sh
# PDCurses 3.9 (public domain) for the Windows console build of FroxComposband:
# its wincon port draws in the Windows console, wide characters and UTF-8
# on, built once into out-win/pdcurses (curses.h, pdcurses.a) and linked in
# statically. Called by asciiverse/build.sh on Windows (MSYS2), with CC
# set; not a build script of its own.
set -eu
PDCURSES_TAG=3.9
PDCURSES_COMMIT=6c1f95c4fa9f9f105879c2d99dd72a5bf335c046
[ -f out-win/pdcurses/pdcurses.a ] && exit 0
rm -rf out-win/pdcurses-src && mkdir -p out-win
git clone -q --depth 1 --branch "$PDCURSES_TAG" https://github.com/wmcbrine/PDCurses.git out-win/pdcurses-src
[ "$(git -C out-win/pdcurses-src rev-parse HEAD)" = "$PDCURSES_COMMIT" ] \
  || { echo "PDCurses $PDCURSES_TAG is not $PDCURSES_COMMIT" >&2; exit 1; }
make -C out-win/pdcurses-src/wincon CC="${CC:-cc}" WIDE=Y UTF8=Y libs >/dev/null
mkdir -p out-win/pdcurses
cp out-win/pdcurses-src/curses.h out-win/pdcurses-src/panel.h out-win/pdcurses/
cp out-win/pdcurses-src/wincon/pdcurses.a out-win/pdcurses/
echo "built PDCurses $PDCURSES_TAG"
