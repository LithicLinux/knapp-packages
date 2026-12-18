# info.sh

PACKAGE_NAME='lib/libcapstone'
DESCRIPTION='Capstone disassembly/disassembler framework.'

TARGET='libcapstone'
VERSION='6.0.0'
SOURCES="
https://github.com/capstone-engine/capstone/releases/download/${VERSION}-Alpha10/capstone-${VERSION}-Alpha10.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='shared no-static debug sh reduce-x86-instructions asan'
