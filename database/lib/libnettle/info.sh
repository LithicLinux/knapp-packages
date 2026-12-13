# info.sh

PACKAGE_NAME='lib/libnettle'
DESCRIPTION='The libevent API provides a mechanism to execute a callback function when a specific event occurs on a file descriptor or after a timeout has been reached. Furthermore, libevent also support callbacks due to signals or regular timeouts. '

TARGET='libnettle'
VERSION='3.6'
SOURCES="
https://ftpmirror.gnu.org/nettle/nettle-${VERSION}.tar.gz
https://mirrors.kernel.org/gnu/nettle/nettle-${VERSION}.tar.gz
https://mirrors.tuna.tsinghua.edu.cn/gnu/nettle/nettle-${VERSION}.tar.gz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='assembler static shared pic gcov documentation fat arm-neon arm64-crypto x86-aesni x86-sha-ni x86-pclmul power-crypto-ext power-altivec power9 s390x-vf s390x-msa extra-asserts mini-gmp ld-version-script disable-openssl'
