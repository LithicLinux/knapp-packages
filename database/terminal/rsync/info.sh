# info.sh

PACKAGE_NAME='terminal/rsync'
DESCRIPTION='rsync is an open source utility that provides fast incremental file transfer. rsync is freely available under the GNU General Public License and is currently being maintained by the rsync project. '

TARGET='rsync'
VERSION='3.5.2'
SOURCES="
https://download.samba.org/pub/rsync/rsync-${VERSION}.tar.gz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='silent-rules rrsync included-popt included-zlib secluded-args debug profile coverage openat2 md2man maintainer-mode roll-simd largefile no-ipv6 locale openssl md5-asm roll-asm xxhash zstd lz4 idn iconv-open iconv acl-support xattr-support year2038'
