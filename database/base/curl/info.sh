# info.sh

PACKAGE_NAME='base/curl'
DESCRIPTION='curl is a tool for transferring data from or to a server using URLs.'

TARGET='curl'
VERSION='8.23.0'
SOURCES="
https://curl.se/download/curl-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='silent-rules debug no-http no-ftp file ipfs ldap ldaps rtsp proxy dict telnet tftp pop3 imap smtp gopher mqtt manual docs ca-native ca-search ca-search-safe versioned-symbols sspi no-optimize aws no-zstd no-brotli no-libpsl no-libgsasl no-libssh2 no-ldap no-libidn2 no-nghttp2 no-ngtcp2 no-nghttp3 no-quiche no-libuv no-libssh no-ssl'
