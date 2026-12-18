. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh

build_package()
{
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" --disable-nls --disable-rpath --disable-case-insensitive-file-system --disable-largefile --disable-year2038 --disable-silent-rules --disable-load --disable-posix-spawn --without-dmalloc --without-guile --enable-option-checking
	
	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'nls')
				set -- "$@" --enable-nls
				;;
			'rpath')
				set -- "$@" --enable-rpath
				;;
			'case-insensitive-file-system')
				set -- "$@" --enable-case-insensitive-file-system
				;;
			'largefile')
				set -- "$@" --enable-largefile
				;;
			'year2038')
				set -- "$@" --enable-year2038
				;;
			'silent-rules')
				set -- "$@" --enable-silent-rules
				;;
			'load')
				set -- "$@" --enable-load
				;;
			'posix-spawn')
				set -- "$@" --enable-posix-spawn
				;;
			'dmalloc')
				set -- "$@" --with-dmalloc
				;;
			'guile')
				set -- "$@" --with-guile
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
