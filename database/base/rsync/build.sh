. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh

build_package()
{	
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" --without-rrsync --without-included-popt --without-included-zlib --without-secluded-args --disable-debug --disable-profile --disable-coverage --disable-openat2 --disable-md2man --disable-maintainer-mode --disable-roll-simd --disable-largefile --enable-ipv6 --disable-locale --disable-openssl --disable-md5-asm --disable-roll-asm --disable-xxhash --disable-zstd --disable-lz4 --disable-idn --disable-iconv-open --disable-iconv --disable-acl-support --disable-xattr-support --disable-year2038

	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'rrsync')
				set -- "$@" --with-rrsync
				;;
			'included-popt')
				set -- "$@" --with-included-popt
				;;
			'included-zlib')
				set -- "$@" --with-included-zlib
				;;
			'secluded-args')
				set -- "$@" --with-secluded-args
				;;
			'debug')
				set -- "$@" --enable-debug
				;;
			'profile')
				set -- "$@" --enable-profile
				;;
			'coverage')
				set -- "$@" --enable-coverage
				;;
			'openat2')
				set -- "$@" --enable-openat2
				;;
			'md2man')
				set -- "$@" --enable-md2man
				;;
			'maintainer-mode')
				set -- "$@" --enable-maintainer-mode
				;;
			'roll-simd')
				set -- "$@" --enable-roll-simd
				;;
			'largefile')
				set -- "$@" --enable-largefile
				;;
			'no-ipv6')
				set -- "$@" --disable-ipv6
				;;
			'locale')
				set -- "$@" --enable-locale
				;;
			'openssl')
				set -- "$@" --enable-openssl
				;;
			'md5-asm')
				set -- "$@" --enable-md5-asm
				;;
			'roll-asm')
				set -- "$@" --enable-roll-asm
				;;
			'xxhash')
				set -- "$@" --enable-xxhash
				;;
			'zstd')
				set -- "$@" --enable-zstd
				;;
			'lz4')
				set -- "$@" --enable-lz4
				;;
			'idn')
				set -- "$@" --enable-idn
				;;
			'iconv-open')
				set -- "$@" --enable-iconv-open
				;;
			'iconv')
				set -- "$@" --enable-iconv
				;;
			'acl-support')
				set -- "$@" --enable-acl-support
				;;
			'xattr-support')
				set -- "$@" --enable-xattr-support
				;;
			'year2038')
				set -- "$@" --enable-year2038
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
	
	# patches
	
	sed -i "563s|\"unsafe\"|'unsafe'|" rsync.1.md || exit 1
	sed -i "708s|\"log file\"|'log file'|; 709s|\"log format\"|'log format'|" rsync.1.md || exit 1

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
