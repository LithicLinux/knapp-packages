# info.sh

PACKAGE_NAME='system/xz-utils'
DESCRIPTION='XZ Utils are a complete C99 implementation of the .xz file format. XZ Utils were originally written for POSIX systems but have been ported to a few non-POSIX systems as well.'

TARGET='xz-utils'
VERSION='5.8.3'
SOURCES="
https://github.com//tukaani-project/xz/releases/download/v${VERSION}/xz-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='debug microlzma lzip small doc doxygen silent-rules nls rpath largefile year2038'
