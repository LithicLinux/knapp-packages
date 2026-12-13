. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh

build_package()
{	
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" --disable-silent-rules --disable-largefile --disable-man --disable-lastlog --disable-nls --disable-rpath --without-audit --without-libpam --without-btrfs --without-selinux --without-acl --without-skey --without-tcb --without-bcrypt --without-yescrypt --without-nscd --without-sssd --without-su --without-libbsd --without-fcaps --disable-logind --enable-syslog

	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
						'silent-rules')
				set -- "$@" --enable-silent-rules
				;;
			'largefile')
				set -- "$@" --enable-largefile
				;;
			'man')
				set -- "$@" --enable-man
				;;
			'lastlog')
				set -- "$@" --enable-lastlog
				;;
			'nls')
				set -- "$@" --enable-nls
				;;
			'rpath')
				set -- "$@" --enable-rpath
				;;
			'audit')
				set -- "$@" --with-audit
				;;
			'libpam')
				set -- "$@" --with-libpam
				;;
			'btrfs')
				set -- "$@" --with-btrfs
				;;
			'selinux')
				set -- "$@" --with-selinux
				;;
			'acl')
				set -- "$@" --with-acl
				;;
			'skey')
				set -- "$@" --with-skey
				;;
			'tcb')
				set -- "$@" --with-tcb
				;;
			'bcrypt')
				set -- "$@" --with-bcrypt
				;;
			'yescrypt')
				set -- "$@" --with-yescrypt
				;;
			'nscd')
				set -- "$@" --with-nscd
				;;
			'sssd')
				set -- "$@" --with-sssd
				;;
			'su')
				set -- "$@" --with-su
				;;
			'libbsd')
				set -- "$@" --with-libbsd
				;;
			'fcaps')
				set -- "$@" --with-fcaps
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
