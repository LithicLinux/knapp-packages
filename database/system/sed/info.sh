# info.sh

PACKAGE_NAME='system/sed'
DESCRIPTION='GNU sed (stream editor) is a non-interactive command-line text editor. '

TARGET='sed'
VERSION='4.10'
SOURCES="
https://ftpmirror.gnu.org/sed/sed-${VERSION}.tar.xz
https://mirrors.kernel.org/gnu/sed/sed-${VERSION}.tar.xz
https://https://mirrors.tuna.tsinghua.edu.cn/gnu/sed/sed-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='silent-rules largefile year2038 nls rpath acl no-i18n xattr assert'
