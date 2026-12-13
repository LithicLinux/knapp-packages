# info.sh

PACKAGE_NAME='build/make'
DESCRIPTION='GNU Make GNU Make is a tool which controls the generation of executables and other non-source files of a program from the program source files.'

TARGET='make'
VERSION='4.4'
SOURCES="
https://ftp.gnu.org/gnu/make/make-${VERSION}.tar.gz
https://mirrors.kernel.org/gnu/make/make-${VERSION}.tar.gz
https://mirrors.tuna.tsinghua.edu.cn/gnu/make/make-${VERSION}.tar.gz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='nls rpath case-insensitive-file-system largefile year2038 silent-rules load posix-spawn dmalloc guile'
