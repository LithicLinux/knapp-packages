. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh

build_package()
{	
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" --disable-silent-rules --disable-fuzzing --disable-debug --disable-optimizations --disable-asan --disable-static --disable-utempter --disable-utf8proc --disable-cgroups --disable-sixel --disable-jemalloc
	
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
			'fuzzing')
				set -- "$@" --enable-fuzzing
				;;
			'debug')
				set -- "$@" --enable-debug
				;;
			'optimizations')
				set -- "$@" --enable-optimizations
				;;
			'asan')
				set -- "$@" --enable-asan
				;;
			'static')
				set -- "$@" --enable-static
				;;
			'utempter')
				set -- "$@" --enable-utempter
				;;
			'utf8proc')
				set -- "$@" --enable-utf8proc
				;;
			'cgroups')
				set -- "$@" --enable-cgroups
				;;
			'sixel')
				set -- "$@" --enable-sixel
				;;
			'jemalloc')
				set -- "$@" --enable-jemalloc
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
