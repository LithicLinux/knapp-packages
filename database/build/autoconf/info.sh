# info.sh

PACKAGE_NAME='build/autoconf'
DESCRIPTION='Autoconf is an extensible package of M4 macros that produce shell scripts to automatically configure software source code packages.'

TARGET='autoconf'
VERSION='2.73'
SOURCES="
https://ftpmirror.gnu.org/autoconf/autoconf-${VERSION}.tar.xz
https://mirrors.kernel.org/gnu/autoconf/autoconf-${VERSION}.tar.xz
https://mirror4.lzu.edu.cn/gnu/autoconf/autoconf-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='silent-rules'
