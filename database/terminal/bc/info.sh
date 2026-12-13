# info.sh

PACKAGE_NAME='terminal/bc'
DESCRIPTION='An implementation of the POSIX bc calculator with GNU extensions and dc.'

TARGET='bc'
VERSION='1.08.2'
SOURCES="
https://mirrors.kernel.org/gnu/bc/bc-${VERSION}.tar.gz
https://mirrors.tuna.tsinghua.edu.cn/gnu/bc/bc-${VERSION}.tar.gz
"

# Unfortunately gnu server is down, so i'll only put two links

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='none'
