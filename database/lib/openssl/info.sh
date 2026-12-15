# info.sh

PACKAGE_NAME='lib/openssl'
DESCRIPTION='The OpenSSL software library is a robust, commercial-grade, full-featured toolkit for general-purpose cryptography and secure communication. It is developed under the OpenSSL Mission with support from the OpenSSL Foundation and OpenSSL Corporation.'

TARGET='openssl'
VERSION='4.1.1'
SOURCES="
https://github.com/openssl/openssl/releases/download/openssl-${VERSION}/openssl-${VERSION}.tar.gz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='acvp-tests allocfail-tests apps no-argon2 aria no-aria asan asm async autoload-config no-autoload-config brotli brotli-dynamic no-buildtest-c++ bulk camellia no-camellia cmp no-cmp cms no-cms comp no-comp crypto-mdebug ct no-ct default-thread-pool no-default-thread-pool demos des no-des docs dtls no-dtls dtls1 no-dtls1 ec2m no-ec2m ech no-ech fips no-fips gost no-gost h3demo no-http idea no-idea ktls no-ktls legacy ml-dsa no-ml-dsa ml-kem no-ml-kem msan ocsp no-ocsp psk no-psk quic no-quic rc4 no-rc4 rdrand no-rdrand sctp no-sctp no-secure-memory no-seed shared slh-dsa no-slh-dsa sm2 no-sm2 sm3 no-sm3 sm4 no-sm4 sock no-sock srp no-srp ssl-trace no-ssl-trace tests no-tests tfo no-tfo thread-pool no-thread-pool threads no-threads tls1 no-tls1 tls1_1 no-tls1_1 trace no-trace weak-ssl-ciphers no-weak-ssl-ciphers zlib zlib-dynamic zstd zstd-dynamic'
