# info.sh

PACKAGE_NAME='system/findutils'
DESCRIPTION='The GNU Find Utilities are the basic directory searching utilities of the GNU operating system.'

TARGET='findutils'
VERSION='4.9.0'
SOURCES="
https://ftpmirror.gnu.org/findutils/findutils-${VERSION}.tar.xz
https://mirrors.kernel.org/gnu/findutils/findutils-${VERSION}.tar.xz
https://https://mirrors.tuna.tsinghua.edu.cn/gnu/findutils/findutils-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='silent-rules largefile year2038 nls rpath'
