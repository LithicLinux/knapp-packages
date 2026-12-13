# info.sh

PACKAGE_NAME='system/dbus'
DESCRIPTION='D-Bus is a message bus system, a simple way for applications to talk to one another.'

TARGET='dbus'
VERSION='1.16.2'
SOURCES="
https://dbus.freedesktop.org/releases/dbus/dbus-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='asserts checks intrusive-tests installed-tests tools verbose-mode'
