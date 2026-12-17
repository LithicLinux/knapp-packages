# info.sh

PACKAGE_NAME='system/shadow-utils'
DESCRIPTION='The shadow-utils package includes the necessary programs for converting UNIX password files to the shadow password format, plus programs for managing user and group accounts.'

TARGET='shadow-utils'
VERSION='4.20.2'
SOURCES="
https://github.com/shadow-maint/shadow/releases/download/${VERSION}/shadow-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='silent-rules largefile man lastlog nls rpath audit libpam btrfs selinux acl skey tcb bcrypt yescrypt nscd sssd su libbsd fcaps'
