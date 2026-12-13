# info.sh

PACKAGE_NAME='base/libc++'
DESCRIPTION='libc++ is a new implementation of the C++ standard library, targeting C++11 and above. It aims to provide high performance, standards-conformance, and portability, and supports various platforms and compilers.'

TARGET='libc++'
VERSION='23.1.7'
SOURCES="
https://github.com/llvm/llvm-project/releases/download/llvmorg-${VERSION}/llvm-project-${VERSION}.src.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='none'
