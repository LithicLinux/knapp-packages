# info.sh

PACKAGE_NAME='build/bison'
DESCRIPTION='Bison is a general-purpose parser generator that converts an annotated context-free grammar into a deterministic LR or generalized LR (GLR) parser employing LALR(1) parser tables.'

TARGET='bison'
VERSION='3.8.2'
SOURCES="
https://ftpmirror.gnu.org/bison/bison-${VERSION}.tar.xz
https://mirrors.kernel.org/gnu/bison/bison-${VERSION}.tar.xz
https://mirrors.tuna.tsinghua.edu.cn/gnu/bison/bison-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='silent-rules largefile year2038 rpath yacc assert relocatable nls'
