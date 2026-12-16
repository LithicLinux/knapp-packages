# info.sh

PACKAGE_NAME='system/kmod'
DESCRIPTION='kmod is a set of tools to handle common tasks with Linux kernel modules like insert, remove, list, check properties, resolve dependencies and aliases.'

TARGET='kmod'
VERSION='34'
SOURCES="
https://github.com/kmod-project/kmod/archive/refs/tags/v${VERSION}.tar.gz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='libarchive verbose-makecmds elf-shlibs bsd-shlibs profile gcov hardening jbd-debug blkid-debug testio-debug developer-features libuuid libblkid subset backtrace debugfs imager resizer defrag fsck e2initrd-helper tls uuidd mmp tdb bmap-stats bmap-stats-ops nls rpath largefile fuse2fs lto ubsan addrsan threadsan fuzzing no-symlink-build no-symlink-install no-relative-symlinks'
