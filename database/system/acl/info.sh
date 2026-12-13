# info.sh

PACKAGE_NAME='system/acl'
DESCRIPTION='Commands for Manipulating POSIX Access Control Lists.'

TARGET='acl'
VERSION='2.4.0'
SOURCES="
https://download.savannah.nongnu.org/releases/acl/acl-${VERSION}.tar.xz
https://ftp.osuosl.org/pub/lfs/lfs-packages/13.1/acl-${VERSION}.tar.xz
https://www.mirrorservice.org/sites/download.savannah.gnu.org/releases/acl/acl-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='silent-rules debug year2038 nls static rpath'
