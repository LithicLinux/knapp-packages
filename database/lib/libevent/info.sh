# info.sh

PACKAGE_NAME='lib/libevent'
DESCRIPTION='The libevent API provides a mechanism to execute a callback function when a specific event occurs on a file descriptor or after a timeout has been reached. Furthermore, libevent also support callbacks due to signals or regular timeouts. '

TARGET='libevent'
VERSION='2.1.13'
SOURCES="
https://github.com/libevent/libevent/releases/download/release-${VERSION}-stable/libevent-${VERSION}-stable.tar.gz
https://sourceforge.net/projects/libevent.mirror/files/release-${VERSION}-stable/libevent-${VERSION}-stable.tar.gz/download
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='silent-rules openssl debug-mode samples verbose-debug large-file doxygen-doc doxygen-dot doxygen-man doxygen-rtf doxygen-xml doxygen-chm doxygen-chi doxygen-html doxygen-ps doxygen-pdf year2038'
