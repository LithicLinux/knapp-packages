# info.sh

PACKAGE_NAME='lib/libmpg123'
DESCRIPTION='libmpg123 is a fast console MPEG Audio Player and decoder library.'

TARGET='libmpg123'
VERSION='1.34.1'
SOURCES="
https://sourceforge.net/projects/mpg123/files/mpg123/${VERSION}/mpg123-${VERSION}.tar.bz2/download
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='optimization-1 optimization-2 optimization-3 optimization-4 audio-alsa audio-tinyalsa audio-dummy audio-jack audio-oss audio-pulse audio-sdl audio-portaudio audio-sndio cpu-generic cpu-generic_nofpu cpu-generic_dither cpu-x86-64 cpu-x86 cpu-avx cpu-sse cpu-i586 cpu-neon64 cpu-aarch64 cpu-neon cpu-arm_fpu cpu-arm_nofpu components programs libmpg123 libout123 libout123-modules libsyn123 layer1 layer2 debug xdebug nagging gapless fifo id3v2 ntom downsample feeder moreinfo messages runtime-tables new-huffman int-quality 8bit 32bit real equalizer yasm ieeefloat cases buffer modules largefile feature_report ipv6 network'
