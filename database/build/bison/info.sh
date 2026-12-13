# info.sh

PACKAGE_NAME='build/bison'
DESCRIPTION='GNU Automake is a software development tool to automate parts of the compilation process. It eases common compilation problems. For example, it points to needed dependencies.'

TARGET='bison'
VERSION='3.8.2'
SOURCES="
https://ftpmirror.gnu.org/bison/bison-${VERSION}.tar.xz
https://mirrors.kernel.org/gnu/bison/bison-${VERSION}.tar.xz
https://mirrors.tuna.tsinghua.edu.cn/gnu/bison/bison-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='silent-rules largefile year2038 rpath yacc asserts relocatable nls'
