. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh

build_package()
{	
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" FORCE_UNSAFE_CONFIGURE=1 --disable-silent-rules --disable-largefile --disable-nls --disable-rpath --disable-acl --enable-i18n --disable-xattr --disable-assert --disable-year2038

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
			'year2038')
				set -- "$@" --enable-year2038
				;;
			'nls')
				set -- "$@" --enable-nls
				;;
			'rpath')
				set -- "$@" --enable-rpath
				;;
			'acl')
				set -- "$@" --enable-acl
				;;
			'no-i18n')
				set -- "$@" --disable-i18n
				;;
			'xattr')
				set -- "$@" --enable-xattr
				;;
			'assert')
				set -- "$@" --enable-assert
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
