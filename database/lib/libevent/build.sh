. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh

build_package()
{	
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" --disable-silent-rules --disable-openssl --disable-debug-mode --disable-samples --disable-verbose-debug --disable-largefile --disable-doxygen-doc --disable-doxygen-dot --disable-doxygen-man --disable-doxygen-rtf --disable-doxygen-xml --disable-doxygen-chm --disable-doxygen-chi --disable-doxygen-html --disable-doxygen-ps --disable-doxygen-pdf --disable-year2038
	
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
			'openssl')
				set -- "$@" --enable-openssl
				;;
			'debug-mode')
				set -- "$@" --enable-debug-mode
				;;
			'samples')
				set -- "$@" --enable-samples
				;;
			'verbose-debug')
				set -- "$@" --enable-verbose-debug
				;;
			'large-file')
				set -- "$@" --enable-largefile
				;;
			'doxygen-doc')
				set -- "$@" --enable-doxygen-doc
				;;
			'doxygen-dot')
				set -- "$@" --enable-doxygen-dot
				;;
			'doxygen-man')
				set -- "$@" --enable-doxygen-man
				;;
			'doxygen-rtf')
				set -- "$@" --enable-doxygen-rtf
				;;
			'doxygen-xml')
				set -- "$@" --enable-doxygen-xml
				;;
			'doxygen-chm')
				set -- "$@" --enable-doxygen-chm
				;;
			'doxygen-chi')
				set -- "$@" --enable-doxygen-chi
				;;
			'doxygen-html')
				set -- "$@" --enable-doxygen-html
				;;
			'doxygen-ps')
				set -- "$@" --enable-doxygen-ps
				;;
			'doxygen-pdf')
				set -- "$@" --enable-doxygen-pdf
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
