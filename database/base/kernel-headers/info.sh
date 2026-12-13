# info.sh

PACKAGE_NAME='base/kernel-headers'
DESCRIPTION='kernel headers are the Linux kernel headers files that describe the interface between the kernel and the userspace, permitting compiling software and other software that requires kernel APIs.'

TARGET='kernel-headers'
VERSION='7.3.8'
SOURCES="
https://cdn.kernel.org/pub/linux/kernel/v7.x/linux-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='none'
