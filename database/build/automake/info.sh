# info.sh

PACKAGE_NAME='build/automake'
DESCRIPTION='GNU Automake is a software development tool to automate parts of the compilation process. It eases common compilation problems. For example, it points to needed dependencies.'

TARGET='automake'
VERSION='1.19'
SOURCES="
https://ftpmirror.gnu.org/automake/automake-${VERSION}.tar.xz
https://mirrors.kernel.org/gnu/automake/automake-${VERSION}.tar.gz
https://mirrors.tuna.tsinghua.edu.cn/gnu/automake/automake-${VERSION}.tar.gz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='silent-rules'
