# info.sh

PACKAGE_NAME='system/bzip2'
DESCRIPTION='bzip2 is a freely available, patent free, high-quality data compressor. It typically compresses files to within 10% to 15% of the best available techniques (the PPM family of statistical compressors), whilst being around twice as fast at compression and six times faster at decompression.'

TARGET='bzip2'
VERSION='1.0.8'
SOURCES="
https://www.sourceware.org/pub/bzip2/bzip2-${VERSION}.tar.gz
https://mirrors.kernel.org/sourceware/bzip2/bzip2-${VERSION}.tar.gz
https://mirrors.tuna.tsinghua.edu.cn/sourceware/bzip2/bzip2-${VERSION}.tar.gz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='none'
