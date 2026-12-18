# info.sh

PACKAGE_NAME='lib/libunistring'
DESCRIPTION='This library provides functions for manipulating Unicode strings and for manipulating C strings according to the Unicode standard.'

TARGET='libunistring'
VERSION='1.5'
SOURCES="
https://ftpmirror.gnu.org/libunistring/libunistring-${VERSION}.tar.gz
https://mirrors.kernel.org/gnu/libunistring/libunistring-${VERSION}.tar.gz
https://mirrors.tuna.tsinghua.edu.cn/gnu/libunistring/libunistring-${VERSION}.tar.gz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='silent-rules largefile rpath namespacing year2038 no-relocatable'
