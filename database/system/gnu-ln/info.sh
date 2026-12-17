# info.sh

PACKAGE_NAME='system/gnu-ln'
DESCRIPTION='GNU implementation of ln, supporting hard and symbolic links.'

TARGET='ln'
VERSION='9.9'
SOURCES="
https://ftp.gnu.org/gnu/coreutils/coreutils-${VERSION}.tar.xz
https://mirrors.kernel.org/gnu/coreutils/coreutils-${VERSION}.tar.xz
https://mirrors.tuna.tsinghua.edu.cn/gnu/coreutils/coreutils-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='libgmp systemd selinux libsmack year2038 nls libcap xattr rpath assert acl largefile silent-rules'
