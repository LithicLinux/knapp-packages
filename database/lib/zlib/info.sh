# info.sh

PACKAGE_NAME='lib/zlib'
DESCRIPTION='zlib is a data format and a lossless data compression software library created by Jean-Loup Gailly and Mark Adler. The library implements the Deflate algorithm and supports compressing and decompressing data using the zlib data format, the gzip file format, or simply as a Deflate stream.'

TARGET='zlib'
VERSION='1.4'
SOURCES="
https://www.zlib.net/zlib-${VERSION}.tar.gz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='none'
