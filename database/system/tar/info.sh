# info.sh

PACKAGE_NAME='system/tar'
DESCRIPTION='GNU Tar provides the ability to create tar archives, as well as various other kinds of manipulation'

TARGET='tar'
VERSION='1.35'
SOURCES="
https://ftpmirror.gnu.org/tar/tar-${VERSION}.tar.xz
https://mirrors.kernel.org/gnu/tar/tar-${VERSION}.tar.xz
https://https://mirrors.tuna.tsinghua.edu.cn/gnu/tar/tar-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='silent-rules largefile year2038 nls rpath acl backup-scripts'
