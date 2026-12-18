# info.sh

PACKAGE_NAME='system/e2fsprogs'
DESCRIPTION='e2fsprogs (sometimes called the e2fs programs) is a set of utilities for maintaining the ext2, ext3 and ext4 file systems for the Linux kernel.'

TARGET='e2fsprogs'
VERSION='1.47.4'
SOURCES="
https://git.kernel.org/pub/scm/fs/ext2/e2fsprogs.git/snapshot/e2fsprogs-${VERSION}.tar.gz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='libarchive diet-libc libuuid libblkid subset backtrace debugfs imager resizer defrag fsck e2initrd-helper tls uuidd mmp tdb bmap-stats bmap-stats-ops nls rpath largefile fuse2fs lto ubsan addrsan threadsan fuzzing year2038 profile gcov hardening jbd-debug blkid-debug testio-debug elf-shlibs no-symlink-install no-relative-symlinks no-symlink-build'
