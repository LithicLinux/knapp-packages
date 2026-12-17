# info.sh

PACKAGE_NAME='build/meson'
DESCRIPTION='Meson is an open source build system meant to be both extremely fast, and, even more importantly, as user friendly as possible.'

TARGET='meson'
VERSION='1.12.1'
SOURCES="
https://github.com/mesonbuild/meson/releases/download/${VERSION}/meson-${VERSION}.tar.gz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='silent-rules largefile year2038 rpath yacc asserts relocatable nls'
