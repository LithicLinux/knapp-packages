# info.sh

PACKAGE_NAME='lib/gnutls'
DESCRIPTION='GnuTLS (GNU Transport Layer Security Library), is a free software implementation of the TLS, SSL and DTLS protocols. It offers an application programming interface (API) for applications to enable secure communication over the network transport layer, as well as interfaces to access X.509, PKCS #12, OpenPGP and other structures.'

TARGET='gnutls'
VERSION='3.7.11'
SOURCES="
https://www.gnupg.org/ftp/gcrypt/gnutls/v3.7/gnutls-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='silent-rules largefile doc manpages tools cxx dyn-ncrypt heartbeat-support alpn-support srp-authentication psk-authentication anon-authentication dhe ecdhe gost cryptodev afalg ktls ocsp gtk-doc gtk-doc-html gtk-doc-pdf nls rpath libdane guile nettle-mini included-libtasn1 included-unistring idn p11-kit tpm2 tpm zlib brotli zstd bash-tests tests valgrind-tests full-test-suite sha1-support openssl-compatibility'
