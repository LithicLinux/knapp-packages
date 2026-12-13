# info.sh

PACKAGE_NAME='system/diffutils'
DESCRIPTION='GNU Diffutils is a package of several programs related to finding differences between files.'

TARGET='diffutils'
VERSION='3.9'
SOURCES="
https://ftpmirror.gnu.org/diffutils/diffutils-${VERSION}.tar.xz
https://mirrors.kernel.org/gnu/diffutils/diffutils-${VERSION}.tar.xz
https://https://mirrors.tuna.tsinghua.edu.cn/gnu/diffutils/diffutils-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='silent-rules largefile year2038 nls rpath'
