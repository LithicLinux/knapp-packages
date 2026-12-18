# info.sh

PACKAGE_NAME='lib/libnettle'
DESCRIPTION='Nettle is a cryptographic library that is designed to fit easily in more or less any context: In crypto toolkits for object-oriented languages (C++, Python, Pike, ...), in applications like LSH or GNUPG, or even in kernel space. '

TARGET='libnettle'
VERSION='3.6'
SOURCES="
https://ftpmirror.gnu.org/nettle/nettle-${VERSION}.tar.gz
https://mirrors.kernel.org/gnu/nettle/nettle-${VERSION}.tar.gz
https://mirrors.tuna.tsinghua.edu.cn/gnu/nettle/nettle-${VERSION}.tar.gz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='assembler static no-shared no-pic gcov documentation fat arm-neon arm64-crypto x86-aesni x86-sha-ni x86-pclmul power-crypto-ext power-altivec power9 s390x-vf s390x-msa extra-asserts no-mini-gmp ld-version-script no-openssl'
