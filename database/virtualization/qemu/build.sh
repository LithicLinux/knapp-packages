. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh

build_package()
{	
	set -- --prefix="$PREFIX" --cc="$CC" --extra-cflags="$CFLAGS" --disable-af-xdp --disable-alsa --disable-attr --disable-auth-pam --disable-blkio --disable-bochs --disable-bpf --disable-brlapi --disable-bzip2 --disable-canokey --disable-cap-ng --disable-capstone --disable-cloop --disable-cocoa --disable-colo-proxy --disable-coreaudio --disable-crypto-afalg --disable-curl --disable-curses --disable-dbus-display --disable-dmg --disable-docs --disable-dsound --disable-fuse --disable-fuse-lseek --disable-gcrypt --disable-gettext --disable-gio --disable-gnutls --disable-gtk --disable-guest-agent --disable-guest-agent-msi --disable-hmp --disable-hv-balloon --disable-hvf --disable-iconv --disable-igvm --disable-jack --disable-keyring --disable-kvm --disable-l2tpv3 --disable-libcbor --disable-libdaxctl --disable-libdw --disable-libiscsi --disable-libkeyutils --disable-libnfs --disable-libpmem --disable-libssh --disable-libudev --disable-libusb --disable-libvduse --disable-linux-aio --disable-linux-io-uring --disable-lzfse --disable-lzo --disable-malloc-trim --disable-membarrier --disable-modules --disable-mpath --disable-mshv --disable-multiprocess --disable-netmap --disable-nettle --disable-nitro --disable-numa --disable-nvmm --disable-opengl --disable-oss --disable-pa --disable-parallels --disable-passt --disable-pipewire --disable-pixman --disable-plugins --disable-png --disable-pvg --disable-qatzip --disable-qcow1 --disable-qed --disable-qemu-vnc --disable-qga-vss --disable-qpl --disable-rbd --disable-rdma --disable-replication --disable-rust --disable-rutabaga-gfx --disable-sdl --disable-sdl-image --disable-seccomp --disable-selinux --disable-slirp --disable-slirp-smbd --disable-smartcard --disable-snappy --disable-sndio --disable-sparse --disable-spice --disable-spice-protocol --disable-stack-protector --disable-tcg --disable-tests --disable-tools --disable-tpm --disable-u2f --disable-uadk --disable-usb-redir --disable-valgrind --disable-vde --disable-vdi --disable-vduse-blk-export --disable-vfio-user-server --disable-vhdx --disable-vhost-crypto --disable-vhost-kernel --disable-vhost-net --disable-vhost-user --disable-vhost-user-blk-server --disable-vhost-vdpa --disable-virglrenderer --disable-virtfs --disable-vmdk --disable-vmnet --disable-vnc --disable-vnc-jpeg --disable-vnc-sasl --disable-vpc --disable-vte --disable-vvfat --disable-werror --disable-whpx --disable-xen --disable-xen-pci-passthrough --disable-xkbcommon --disable-zstd --disable-system --disable-user --disable-linux-user --disable-bsd-user --disable-pie

	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'af-xdp')
				set -- "$@" --enable-af-xdp
				;;
			'alsa')
				set -- "$@" --enable-alsa
				;;
			'attr')
				set -- "$@" --enable-attr
				;;
			'auth-pam')
				set -- "$@" --enable-auth-pam
				;;
			'blkio')
				set -- "$@" --enable-blkio
				;;
			'bochs')
				set -- "$@" --enable-bochs
				;;
			'bpf')
				set -- "$@" --enable-bpf
				;;
			'brlapi')
				set -- "$@" --enable-brlapi
				;;
			'bzip2')
				set -- "$@" --enable-bzip2
				;;
			'canokey')
				set -- "$@" --enable-canokey
				;;
			'cap-ng')
				set -- "$@" --enable-cap-ng
				;;
			'capstone')
				set -- "$@" --enable-capstone
				;;
			'cloop')
				set -- "$@" --enable-cloop
				;;
			'cocoa')
				set -- "$@" --enable-cocoa
				;;
			'colo-proxy')
				set -- "$@" --enable-colo-proxy
				;;
			'coreaudio')
				set -- "$@" --enable-coreaudio
				;;
			'crypto-afalg')
				set -- "$@" --enable-crypto-afalg
				;;
			'curl')
				set -- "$@" --enable-curl
				;;
			'curses')
				set -- "$@" --enable-curses
				;;
			'dbus-display')
				set -- "$@" --enable-dbus-display --enable-gio
				;;
			'dmg')
				set -- "$@" --enable-dmg
				;;
			'docs')
				set -- "$@" --enable-docs
				;;
			'dsound')
				set -- "$@" --enable-dsound
				;;
			'fuse')
				set -- "$@" --enable-fuse
				;;
			'fuse-lseek')
				set -- "$@" --enable-fuse-lseek
				;;
			'gcrypt')
				set -- "$@" --enable-gcrypt
				;;
			'gettext')
				set -- "$@" --enable-gettext
				;;
			'gnutls')
				set -- "$@" --enable-gnutls
				;;
			'gtk')
				set -- "$@" --enable-gtk
				;;
			'guest-agent')
				set -- "$@" --enable-guest-agent
				;;
			'guest-agent-msi')
				set -- "$@" --enable-guest-agent-msi
				;;
			'hmp')
				set -- "$@" --enable-hmp
				;;
			'hv-balloon')
				set -- "$@" --enable-hv-balloon
				;;
			'hvf')
				set -- "$@" --enable-hvf
				;;
			'iconv')
				set -- "$@" --enable-iconv
				;;
			'igvm')
				set -- "$@" --enable-igvm
				;;
			'jack')
				set -- "$@" --enable-jack
				;;
			'keyring')
				set -- "$@" --enable-keyring
				;;
			'kvm')
				set -- "$@" --enable-kvm
				;;
			'l2tpv3')
				set -- "$@" --enable-l2tpv3
				;;
			'libcbor')
				set -- "$@" --enable-libcbor
				;;
			'libdaxctl')
				set -- "$@" --enable-libdaxctl
				;;
			'libdw')
				set -- "$@" --enable-libdw
				;;
			'libiscsi')
				set -- "$@" --enable-libiscsi
				;;
			'libkeyutils')
				set -- "$@" --enable-libkeyutils
				;;
			'libnfs')
				set -- "$@" --enable-libnfs
				;;
			'libpmem')
				set -- "$@" --enable-libpmem
				;;
			'libssh')
				set -- "$@" --enable-libssh
				;;
			'libudev')
				set -- "$@" --enable-libudev
				;;
			'libusb')
				set -- "$@" --enable-libusb
				;;
			'libvduse')
				set -- "$@" --enable-libvduse
				;;
			'linux-aio')
				set -- "$@" --enable-linux-aio
				;;
			'linux-io-uring')
				set -- "$@" --enable-linux-io-uring
				;;
			'lzfse')
				set -- "$@" --enable-lzfse
				;;
			'lzo')
				set -- "$@" --enable-lzo
				;;
			'malloc-trim')
				set -- "$@" --enable-malloc-trim
				;;
			'membarrier')
				set -- "$@" --enable-membarrier
				;;
			'modules')
				set -- "$@" --enable-modules
				;;
			'mpath')
				set -- "$@" --enable-mpath
				;;
			'mshv')
				set -- "$@" --enable-mshv
				;;
			'multiprocess')
				set -- "$@" --enable-multiprocess
				;;
			'netmap')
				set -- "$@" --enable-netmap
				;;
			'nettle')
				set -- "$@" --enable-nettle
				;;
			'nitro')
				set -- "$@" --enable-nitro
				;;
			'numa')
				set -- "$@" --enable-numa
				;;
			'nvmm')
				set -- "$@" --enable-nvmm
				;;
			'opengl')
				set -- "$@" --enable-opengl
				;;
			'oss')
				set -- "$@" --enable-oss
				;;
			'pa')
				set -- "$@" --enable-pa
				;;
			'parallels')
				set -- "$@" --enable-parallels
				;;
			'passt')
				set -- "$@" --enable-passt
				;;
			'pipewire')
				set -- "$@" --enable-pipewire
				;;
			'pixman')
				set -- "$@" --enable-pixman
				;;
			'plugins')
				set -- "$@" --enable-plugins
				;;
			'png')
				set -- "$@" --enable-png
				;;
			'pvg')
				set -- "$@" --enable-pvg
				;;
			'qatzip')
				set -- "$@" --enable-qatzip
				;;
			'qcow1')
				set -- "$@" --enable-qcow1
				;;
			'qed')
				set -- "$@" --enable-qed
				;;
			'qemu-vnc')
				set -- "$@" --enable-qemu-vnc
				;;
			'qga-vss')
				set -- "$@" --enable-qga-vss
				;;
			'qpl')
				set -- "$@" --enable-qpl
				;;
			'rbd')
				set -- "$@" --enable-rbd
				;;
			'rdma')
				set -- "$@" --enable-rdma
				;;
			'replication')
				set -- "$@" --enable-replication
				;;
			'rust')
				set -- "$@" --enable-rust
				;;
			'rutabaga-gfx')
				set -- "$@" --enable-rutabaga-gfx
				;;
			'sdl')
				set -- "$@" --enable-sdl
				;;
			'sdl-image')
				set -- "$@" --enable-sdl-image
				;;
			'seccomp')
				set -- "$@" --enable-seccomp
				;;
			'selinux')
				set -- "$@" --enable-selinux
				;;
			'slirp')
				set -- "$@" --enable-slirp
				;;
			'slirp-smbd')
				set -- "$@" --enable-slirp-smbd
				;;
			'smartcard')
				set -- "$@" --enable-smartcard
				;;
			'snappy')
				set -- "$@" --enable-snappy
				;;
			'sndio')
				set -- "$@" --enable-sndio
				;;
			'sparse')
				set -- "$@" --enable-sparse
				;;
			'spice')
				set -- "$@" --enable-spice
				;;
			'spice-protocol')
				set -- "$@" --enable-spice-protocol
				;;
			'stack-protector')
				set -- "$@" --enable-stack-protector
				;;
			'tcg')
				set -- "$@" --enable-tcg
				;;
			'tests')
				set -- "$@" --enable-tests
				;;
			'tools')
				set -- "$@" --enable-tools
				;;
			'tpm')
				set -- "$@" --enable-tpm
				;;
			'u2f')
				set -- "$@" --enable-u2f
				;;
			'uadk')
				set -- "$@" --enable-uadk
				;;
			'usb-redir')
				set -- "$@" --enable-usb-redir
				;;
			'valgrind')
				set -- "$@" --enable-valgrind
				;;
			'vde')
				set -- "$@" --enable-vde
				;;
			'vdi')
				set -- "$@" --enable-vdi
				;;
			'vduse-blk-export')
				set -- "$@" --enable-vduse-blk-export
				;;
			'vfio-user-server')
				set -- "$@" --enable-vfio-user-server
				;;
			'vhdx')
				set -- "$@" --enable-vhdx
				;;
			'vhost-crypto')
				set -- "$@" --enable-vhost-crypto
				;;
			'vhost-kernel')
				set -- "$@" --enable-vhost-kernel
				;;
			'vhost-net')
				set -- "$@" --enable-vhost-net
				;;
			'vhost-user')
				set -- "$@" --enable-vhost-user
				;;
			'vhost-user-blk-server')
				set -- "$@" --enable-vhost-user-blk-server
				;;
			'vhost-vdpa')
				set -- "$@" --enable-vhost-vdpa
				;;
			'virglrenderer')
				set -- "$@" --enable-virglrenderer
				;;
			'virtfs')
				set -- "$@" --enable-virtfs
				;;
			'vmdk')
				set -- "$@" --enable-vmdk
				;;
			'vmnet')
				set -- "$@" --enable-vmnet
				;;
			'vnc')
				set -- "$@" --enable-vnc
				;;
			'vnc-jpeg')
				set -- "$@" --enable-vnc-jpeg
				;;
			'vnc-sasl')
				set -- "$@" --enable-vnc-sasl
				;;
			'vpc')
				set -- "$@" --enable-vpc
				;;
			'vte')
				set -- "$@" --enable-vte
				;;
			'vvfat')
				set -- "$@" --enable-vvfat
				;;
			'werror')
				set -- "$@" --enable-werror
				;;
			'whpx')
				set -- "$@" --enable-whpx
				;;
			'xen')
				set -- "$@" --enable-xen
				;;
			'xen-pci-passthrough')
				set -- "$@" --enable-xen-pci-passthrough
				;;
			'xkbcommon')
				set -- "$@" --enable-xkbcommon
				;;
			'zstd')
				set -- "$@" --enable-zstd
				;;
			'system')
				set -- "$@" --enable-system
				;;
			'user')
				set -- "$@" --enable-user
				;;
			'linux-user')
				set -- "$@" --enable-linux-user
				;;
			'bsd-user')
				set -- "$@" --enable-bsd-user
				;;
			'pie')
				set -- "$@" --enable-pie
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
