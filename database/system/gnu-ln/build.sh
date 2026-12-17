. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh


build_package()
{
	set -- FORCE_UNSAFE_CONFIGURE=1 PREFIX="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" --without-libgmp --without-systemd --without-selinux --without-libsmack --disable-year2038 --disable-nls --disable-libcap --disable-xattr --disable-rpath --disable-assert --disable-acl --disable-largefile --disable-silent-rules --enable-option-checking
	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'libgmp')
				set -- "$@" --with-libgmp
				;;
			'systemd')
				set -- "$@" --with-systemd
				;;
			'selinux')
				set -- "$@" --with-selinux
				;;
			'libsmack')
				set -- "$@" --with-libsmack
				;;
			'year2038')
				set -- "$@" --enable-year2038
				;;
			'nls')
				set -- "$@" --enable-nls
				;;
			'libcap')
				set -- "$@" --enable-libcap
				;;
			'xattr')
				set -- "$@" --enable-xattr
				;;
			'rpath')
				set -- "$@" --enable-rpath
				;;
			'assert')
				set -- "$@" --enable-assert
				;;
			'acl')
				set -- "$@" --enable-acl
				;;
			'largefile')
				set -- "$@" --enable-largefile
				;;
			'silent-rules')
				set -- "$@" --enable-silent-rules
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

# Overwriting the lib.sh install_package

install_package()
{
	cd "$TARGET" || exit 1
	mkdir -p "$DESTDIR$PREFIX/bin/ln" || exit 1
	if ! install -m 755 src/ln "$DESTDIR$PREFIX/bin/ln"; then
		printf "install_package: ERROR: failed to install '%s'\n" "$PACKAGE_NAME"
		reset_logs
		exit 1
	fi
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
