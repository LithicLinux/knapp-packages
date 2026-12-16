# info.sh

PACKAGE_NAME='system/iproute2'
DESCRIPTION='iproute2 is a collection of userspace utilities for controlling and monitoring various aspects of networking in the Linux kernel, including routing, network interfaces, tunnels, traffic control, and network-related device drivers.'

TARGET='iproute2'
VERSION='7.3.0'
SOURCES="
https://github.com/iproute2/iproute2/archive/refs/tags/v${VERSION}.tar.gz
https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/snapshot/iproute2-${VERSION}.tar.gz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='color-auto color-always'
