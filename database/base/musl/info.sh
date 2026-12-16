# info.sh

PACKAGE_NAME='base/musl'
DESCRIPTION='musl libc is a C standard library for Linux that implements the base language standard, POSIX, and widely agreed-upon extensions. It is fast, simple, free and correct.'

TARGET='musl'
VERSION='1.2.6'
SOURCES="
https://musl.libc.org/releases/musl-${VERSION}.tar.gz
https://git.musl-libc.org/cgit/musl/snapshot/musl-${VERSION}.tar.gz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='none'
