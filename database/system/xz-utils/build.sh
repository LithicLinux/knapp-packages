. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh

build_package()
{	
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" --disable-debug --disable-microlzma --disable-lzip-decoder --disable-small --disable-doc --disable-doxygen --disable-silent-rules --disable-nls --disable-rpath --disable-largefile --disable-year2038

	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'debug')
				set -- "$@" --enable-debug
				;;
			'microlzma')
				set -- "$@" --enable-microlzma
				;;
			'lzip')
				set -- "$@" --enable-lzip-decoder
				;;
			'small')
				set -- "$@" --enable-small
				;;
			'doc')
				set -- "$@" --enable-doc
				;;
			'doxygen')
				set -- "$@" --enable-doxygen
				;;
			'silent-rules')
				set -- "$@" --enable-silent-rules
				;;
			'nls')
				set -- "$@" --enable-nls
				;;
			'rpath')
				set -- "$@" --enable-rpath
				;;
			'largefile')
				set -- "$@" --enable-largefile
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
