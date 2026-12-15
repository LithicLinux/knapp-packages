# info.sh

PACKAGE_NAME='system/git'
DESCRIPTION='Git is a free and open source distributed version control system designed to handle everything from small to very large projects with speed and efficiency.'

TARGET='git'
VERSION='2.55.0'
SOURCES="
https://www.kernel.org/pub/software/scm/git/git-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='tcltk expat libpcre2'
