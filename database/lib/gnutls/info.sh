# info.sh

PACKAGE_NAME='lib/gnutls'
DESCRIPTION='The libevent API provides a mechanism to execute a callback function when a specific event occurs on a file descriptor or after a timeout has been reached. Furthermore, libevent also support callbacks due to signals or regular timeouts. '

TARGET='gnutls'
VERSION='3.7'
SOURCES="
https://www.gnupg.org/ftp/gcrypt/gnutls/v${VERSION}/gnutls-${VERSION}.11.tar.xz
https://mirrors.kernel.org/gnu/gnutls/guile-gnutls-3.7.11.tar.gz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='silent-rules largefile doc manpages tools cxx dyn-ncrypt heartbeat-support alpn-support srp-authentication psk-authentication anon-authentication dhe ecdhe gost cryptodev afalg ktls ocsp gtk-doc gtk-doc-html gtk-doc-pdf nls rpath libdane guile nettle-mini included-libtasn1 included-unistring idn p11-kit tpm2 tpm zlib brotli zstd bash-tests tests valgrind-tests full-test-suite sha1-support openssl-compatibility'
