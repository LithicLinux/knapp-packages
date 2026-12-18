# info.sh

PACKAGE_NAME='system/util-linux'
DESCRIPTION='util-linux is a package of utilities distributed by the Linux Kernel Organization for use in a Linux operating system.'

TARGET='util-linux'
VERSION='2.42.4'
SOURCES="
https://git.kernel.org/pub/scm/utils/util-linux/util-linux.git/snapshot/util-linux-${VERSION}.tar.gz
https://github.com/util-linux/util-linux/archive/refs/tags/v${VERSION}.tar.gz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='no-symvers gtk-doc no-largefile no-assert no-nls no-rpath no-asciidoc no-poman no-tls no-widechar libuuid libuuid-force-uuidd liblastlog2 pam-lastlog2 libblkid libmount no-libmount-mountfd-support no-libmount-udev-support libsmartcols libfdisk fdisks mount losetup zramctl fsck partx uuidd uuidgen blkid wipefs mountpoint fallocate unshare nsenter setpriv hardlink eject agetty no-plymouth_support cramfs bfs minix fdformat hwclock no-hwclock-cmos no-hwclock-gplv3 mkfs fstrim swapon lsblk lscpu lsfd lslogins wdctl cal logger whereis pipesz waitpid enosys switch_root pivot_root lsmem chmem ipcmk ipcrm ipcs irqtop lsirq lsns rfkill dmesg exch scriptutils bits hexdump tunelp kill getino last utmpdump line mesg raw rename vipw newgrp no-chfn-chsh-password chfn-chsh no-chsh-only-listed login login-chown-vcs login-stat-mail login-lastlog nologin sulogin su runuser ul more pg setterm schedutils wall write copyfilerange no-bash-completion no-pylibmount no-pg-bell no-colors-default no-year2038 no-makeinstall-chown no-makeinstall-setuid no-makeinstall-tty-setgid no-use-tty-group sulogin-emergency-mount cryptsetup no-python smack no-econf no-util selinux audit no-udev no-ncursesw ncurses slang no-tinfo no-readline utempter no-cap-ng no-libz no-libmagic no-user no-btrfs no-systemd'
