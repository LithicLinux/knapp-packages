. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh

build_package()
{	
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" --disable-silent-rules --disable-rpath --disable-nls --disable-perl-xs --disable-xs-perl-libintl --disable-using-c-texi2any --disable-perl-api-texi-build --disable-year2038
	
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
			'rpath')
				set -- "$@" --enable-rpath
				;;
			'nls')
				set -- "$@" --enable-nls
				;;
			'perl-xs')
				set -- "$@" --enable-perl-xs
				;;
			'xs-perl-libintl')
				set -- "$@" --enable-xs-perl-libintl
				;;
			'c-texi2any')
				set -- "$@" --enable-using-c-texi2any
				;;
			'perl-api-texi-build')
				set -- "$@" --enable-perl-api-texi-build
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
