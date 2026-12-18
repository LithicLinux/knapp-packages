. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh

build_package()
{
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" --disable-all-programs

	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'no-symvers')
				set -- "$@" --disable-symvers
				;;
			'gtk-doc')
				set -- "$@" --enable-gtk-doc
				;;
			'no-largefile')
				set -- "$@" --disable-largefile
				;;
			'no-assert')
				set -- "$@" --disable-assert
				;;
			'no-nls')
				set -- "$@" --disable-nls
				;;
			'no-rpath')
				set -- "$@" --disable-rpath
				;;
			'no-asciidoc')
				set -- "$@" --disable-asciidoc
				;;
			'no-poman')
				set -- "$@" --disable-poman
				;;
			'no-tls')
				set -- "$@" --disable-tls
				;;
			'no-widechar')
				set -- "$@" --disable-widechar
				;;
			'libuuid')
				set -- "$@" --enable-libuuid
				;;
			'libuuid-force-uuidd')
				set -- "$@" --enable-libuuid-force-uuidd
				;;
			'liblastlog2')
				set -- "$@" --enable-liblastlog2
				;;
			'pam-lastlog2')
				set -- "$@" --enable-pam-lastlog2
				;;
			'libblkid')
				set -- "$@" --enable-libblkid
				;;
			'libmount')
				set -- "$@" --enable-libmount
				;;
			'no-libmount-mountfd-support')
				set -- "$@" --disable-libmount-mountfd-support
				;;
			'no-libmount-udev-support')
				set -- "$@" --disable-libmount-udev-support
				;;
			'libsmartcols')
				set -- "$@" --enable-libsmartcols
				;;
			'libfdisk')
				set -- "$@" --enable-libfdisk
				;;
			'fdisks')
				set -- "$@" --enable-fdisks
				;;
			'mount')
				set -- "$@" --enable-mount
				;;
			'losetup')
				set -- "$@" --enable-losetup
				;;
			'zramctl')
				set -- "$@" --enable-zramctl
				;;
			'fsck')
				set -- "$@" --enable-fsck
				;;
			'partx')
				set -- "$@" --enable-partx
				;;
			'uuidd')
				set -- "$@" --enable-uuidd
				;;
			'uuidgen')
				set -- "$@" --enable-uuidgen
				;;
			'blkid')
				set -- "$@" --enable-blkid
				;;
			'wipefs')
				set -- "$@" --enable-wipefs
				;;
			'mountpoint')
				set -- "$@" --enable-mountpoint
				;;
			'fallocate')
				set -- "$@" --enable-fallocate
				;;
			'unshare')
				set -- "$@" --enable-unshare
				;;
			'nsenter')
				set -- "$@" --enable-nsenter
				;;
			'setpriv')
				set -- "$@" --enable-setpriv
				;;
			'hardlink')
				set -- "$@" --enable-hardlink
				;;
			'eject')
				set -- "$@" --enable-eject
				;;
			'agetty')
				set -- "$@" --enable-agetty
				;;
			'no-plymouth_support')
				set -- "$@" --disable-plymouth_support
				;;
			'cramfs')
				set -- "$@" --enable-cramfs
				;;
			'bfs')
				set -- "$@" --enable-bfs
				;;
			'minix')
				set -- "$@" --enable-minix
				;;
			'fdformat')
				set -- "$@" --enable-fdformat
				;;
			'hwclock')
				set -- "$@" --enable-hwclock
				;;
			'no-hwclock-cmos')
				set -- "$@" --disable-hwclock-cmos
				;;
			'no-hwclock-gplv3')
				set -- "$@" --disable-hwclock-gplv3
				;;
			'mkfs')
				set -- "$@" --enable-mkfs
				;;
			'fstrim')
				set -- "$@" --enable-fstrim
				;;
			'swapon')
				set -- "$@" --enable-swapon
				;;
			'lsblk')
				set -- "$@" --enable-lsblk
				;;
			'lscpu')
				set -- "$@" --enable-lscpu
				;;
			'lsfd')
				set -- "$@" --enable-lsfd
				;;
			'lslogins')
				set -- "$@" --enable-lslogins
				;;
			'wdctl')
				set -- "$@" --enable-wdctl
				;;
			'cal')
				set -- "$@" --enable-cal
				;;
			'logger')
				set -- "$@" --enable-logger
				;;
			'whereis')
				set -- "$@" --enable-whereis
				;;
			'pipesz')
				set -- "$@" --enable-pipesz
				;;
			'waitpid')
				set -- "$@" --enable-waitpid
				;;
			'enosys')
				set -- "$@" --enable-enosys
				;;
			'switch_root')
				set -- "$@" --enable-switch_root
				;;
			'pivot_root')
				set -- "$@" --enable-pivot_root
				;;
			'lsmem')
				set -- "$@" --enable-lsmem
				;;
			'chmem')
				set -- "$@" --enable-chmem
				;;
			'ipcmk')
				set -- "$@" --enable-ipcmk
				;;
			'ipcrm')
				set -- "$@" --enable-ipcrm
				;;
			'ipcs')
				set -- "$@" --enable-ipcs
				;;
			'irqtop')
				set -- "$@" --enable-irqtop
				;;
			'lsirq')
				set -- "$@" --enable-lsirq
				;;
			'lsns')
				set -- "$@" --enable-lsns
				;;
			'rfkill')
				set -- "$@" --enable-rfkill
				;;
			'dmesg')
				set -- "$@" --enable-dmesg
				;;
			'exch')
				set -- "$@" --enable-exch
				;;
			'scriptutils')
				set -- "$@" --enable-scriptutils
				;;
			'bits')
				set -- "$@" --enable-bits
				;;
			'hexdump')
				set -- "$@" --enable-hexdump
				;;
			'tunelp')
				set -- "$@" --enable-tunelp
				;;
			'kill')
				set -- "$@" --enable-kill
				;;
			'getino')
				set -- "$@" --enable-getino
				;;
			'last')
				set -- "$@" --enable-last
				;;
			'utmpdump')
				set -- "$@" --enable-utmpdump
				;;
			'line')
				set -- "$@" --enable-line
				;;
			'mesg')
				set -- "$@" --enable-mesg
				;;
			'raw')
				set -- "$@" --enable-raw
				;;
			'rename')
				set -- "$@" --enable-rename
				;;
			'vipw')
				set -- "$@" --enable-vipw
				;;
			'newgrp')
				set -- "$@" --enable-newgrp
				;;
			'no-chfn-chsh-password')
				set -- "$@" --disable-chfn-chsh-password
				;;
			'chfn-chsh')
				set -- "$@" --enable-chfn-chsh
				;;
			'no-chsh-only-listed')
				set -- "$@" --disable-chsh-only-listed
				;;
			'login')
				set -- "$@" --enable-login
				;;
			'login-chown-vcs')
				set -- "$@" --enable-login-chown-vcs
				;;
			'login-stat-mail')
				set -- "$@" --enable-login-stat-mail
				;;
			'login-lastlog')
				set -- "$@" --enable-login-lastlog
				;;
			'nologin')
				set -- "$@" --enable-nologin
				;;
			'sulogin')
				set -- "$@" --enable-sulogin
				;;
			'su')
				set -- "$@" --enable-su
				;;
			'runuser')
				set -- "$@" --enable-runuser
				;;
			'ul')
				set -- "$@" --enable-ul
				;;
			'more')
				set -- "$@" --enable-more
				;;
			'pg')
				set -- "$@" --enable-pg
				;;
			'setterm')
				set -- "$@" --enable-setterm
				;;
			'schedutils')
				set -- "$@" --enable-schedutils
				;;
			'wall')
				set -- "$@" --enable-wall
				;;
			'write')
				set -- "$@" --enable-write
				;;
			'copyfilerange')
				set -- "$@" --enable-copyfilerange
				;;
			'no-bash-completion')
				set -- "$@" --disable-bash-completion
				;;
			'no-pylibmount')
				set -- "$@" --disable-pylibmount
				;;
			'no-pg-bell')
				set -- "$@" --disable-pg-bell
				;;
			'no-colors-default')
				set -- "$@" --disable-colors-default
				;;
			'no-year2038')
				set -- "$@" --disable-year2038
				;;
			'no-makeinstall-chown')
				set -- "$@" --disable-makeinstall-chown
				;;
			'no-makeinstall-setuid')
				set -- "$@" --disable-makeinstall-setuid
				;;
			'no-makeinstall-tty-setgid')
				set -- "$@" --disable-makeinstall-tty-setgid
				;;
			'no-use-tty-group')
				set -- "$@" --disable-use-tty-group
				;;
			'sulogin-emergency-mount')
				set -- "$@" --enable-sulogin-emergency-mount
				;;
			'cryptsetup')
				set -- "$@" --with-cryptsetup
				;;
			'no-python')
				set -- "$@" --without-python
				;;
			'smack')
				set -- "$@" --with-smack
				;;
			'no-econf')
				set -- "$@" --without-econf
				;;
			'no-util')
				set -- "$@" --without-util
				;;
			'selinux')
				set -- "$@" --with-selinux
				;;
			'audit')
				set -- "$@" --with-audit
				;;
			'no-udev')
				set -- "$@" --without-udev
				;;
			'no-ncursesw')
				set -- "$@" --without-ncursesw
				;;
			'ncurses')
				set -- "$@" --with-ncurses
				;;
			'slang')
				set -- "$@" --with-slang
				;;
			'no-tinfo')
				set -- "$@" --without-tinfo
				;;
			'no-readline')
				set -- "$@" --without-readline
				;;
			'utempter')
				set -- "$@" --with-utempter
				;;
			'no-cap-ng')
				set -- "$@" --without-cap-ng
				;;
			'no-libz')
				set -- "$@" --without-libz
				;;
			'no-libmagic')
				set -- "$@" --without-libmagic
				;;
			'no-user')
				set -- "$@" --without-user
				;;
			'no-btrfs')
				set -- "$@" --without-btrfs
				;;
			'no-systemd')
				set -- "$@" --without-systemd
				;;
			*)
				printf "build_package: ERROR: unrecognized attribute '%s' for '%s'\n" "$attribute" "$PACKAGE_NAME"
				reset_logs
				exit 1
				;;
		esac
		printf '%s ' "$attribute" >> "$BUILD_LOGS/build_attributes"
	done

	cd "$TARGET" || exit 1
	./autogen.sh || exit 1
	./configure "$@" || exit 1
	make "-j$JOBS" || exit 1

	date '+%Y-%m-%d %H:%M:%S' > "$BUILD_LOGS/date"
}

case "$1" in
	'fetch_sources'|'prepare_build'|'build_package'|'install_package')
		"$1"
		;;
	*)
		printf 'build.sh: ERROR: unknown function\n'
		exit 1
		;;
esac
