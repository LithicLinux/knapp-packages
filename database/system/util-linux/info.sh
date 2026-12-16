# info.sh

PACKAGE_NAME='system/util-linux'
DESCRIPTION='util-linux is a package of utilities distributed by the Linux Kernel Organization for use in a Linux operating system.'

TARGET='util-linux'
VERSION='2.42.4'
SOURCES="
https://git.kernel.org/pub/scm/utils/util-linux/util-linux.git/snapshot/util-linux-${VERSION}.tar.gz
https://github.com/util-linux/util-linux/archive/refs/tags/v${VERSION}.tar.gz
https://www.kernel.org/pub/linux/utils/util-linux/v${VERSION}/util-linux-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='libarchive verbose-makecmds elf-shlibs bsd-shlibs profile gcov hardening jbd-debug blkid-debug testio-debug developer-features libuuid libblkid subset backtrace debugfs imager resizer defrag fsck e2initrd-helper tls uuidd mmp tdb bmap-stats bmap-stats-ops nls rpath largefile fuse2fs lto ubsan addrsan threadsan fuzzing no-symlink-build no-symlink-install no-relative-symlinks'
