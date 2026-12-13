# info.sh

PACKAGE_NAME='build/cmake'
DESCRIPTION='CMake is the de-facto standard for building C++ code, with over 2 million downloads a month. It’s a powerful, comprehensive solution for managing the software build process.'

TARGET='cmake'
VERSION='4.5.1'
SOURCES="
https://github.com/Kitware/CMake/releases/download/v${VERSION}/cmake-${VERSION}.tar.gz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='sphinx-info sphinx-man sphinx-html sphinx-html-copybutton sphinx-qthelp sphinx-latexpdf debugger system-cppdap system-curl system-expat system-jsoncpp system-zlib system-bzip2 system-liblzma system-nghttp2 system-zstd system-libarchive system-librhash system-libuv'
