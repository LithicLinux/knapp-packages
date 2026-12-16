# info.sh

PACKAGE_NAME='lib/libao'
DESCRIPTION='Libao is a cross-platform audio library that allows programs to output audio using a simple API on a wide variety of platforms.'

TARGET='libao'
VERSION='1.2.0'
SOURCES="
http://downloads.xiph.org/releases/ao/libao-${VERSION}.tar.gz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='x roar-default-slp wmm esd esdtest alsa alsa-mmap broken-oss arts nas pulse silent-rules'
