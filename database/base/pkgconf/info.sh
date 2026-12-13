# info.sh

PACKAGE_NAME='base/pkgconf'
DESCRIPTION='pkg-config is a software development tool that queries information about libraries from a local, file-based database for the purpose of building a codebase that depends on them.'

TARGET='pkgconf'
VERSION='3.0.11'
SOURCES="
https://github.com/pkgconf/pkgconf/releases/download/pkgconf-${VERSION}/pkgconf-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='silent-rules year2038 largefile'
BUILD_ATTRIBUTES='silent-rules debug no-http no-ftp file ipfs ldap ldaps rtsp proxy dict telnet tftp pop3 imap smtp gopher mqtt manual docs ca-native ca-search ca-search-safe versioned-symbols sspi no-optimize aws libpsl no-zstd no-brotli no-libgsasl no-libssh2 no-ldap no-libidn2 no-nghttp2 no-ngtcp2 no-nghttp3 no-quiche no-libuv no-libssh no-ssl'
