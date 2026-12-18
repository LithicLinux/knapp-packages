# info.sh

PACKAGE_NAME='system/linux-firmware'
DESCRIPTION='linux-firmware is a collection of firmware files that Linux drivers load to help hardware such as Wi‑Fi adapters, Bluetooth devices, graphics cards, and audio components work.'

TARGET='linux-firmware'
VERSION='20261124'
SOURCES="
https://gitlab.com/kernel-firmware/linux-firmware/-/archive/${VERSION}/linux-firmware-${VERSION}.tar.gz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='none'
