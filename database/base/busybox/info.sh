# info.sh

PACKAGE_NAME='base/busybox'
DESCRIPTION='BusyBox combines tiny versions of many common UNIX utilities into a single small executable. It provides replacements for most of the utilities you usually find in GNU fileutils, shellutils, etc.'

TARGET='busybox'
VERSION='1.38.0'
SOURCES="
https://busybox.net/downloads/busybox-${VERSION}.tar.bz2
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='none'
