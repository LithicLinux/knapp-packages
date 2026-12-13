# info.sh

PACKAGE_NAME='system/attr'
DESCRIPTION='Commands for Manipulating Filesystem Extended Attributes.'

TARGET='attr'
VERSION='2.6.0'
SOURCES="
https://download.savannah.gnu.org/releases/attr/attr-${VERSION}.tar.gz
https://download-mirror.savannah.gnu.org/releases/attr/attr-${VERSION}.tar.xz
https://gitlab.archlinux.org/archlinux/packaging/packages/attr/-/tags/${VERSION}-1
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='silent-rules debug year2038 nls rpath'
