# info.sh

PACKAGE_NAME='system/kmod'
DESCRIPTION='kmod is a set of tools to handle common tasks with Linux kernel modules like insert, remove, list, check properties, resolve dependencies and aliases.'

TARGET='kmod'
VERSION='34'
SOURCES="
https://github.com/kmod-project/kmod/archive/refs/tags/v${VERSION}.tar.gz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='manpages docs logging debug-messages openssl zstd xz zlib build-tests no-tools'
