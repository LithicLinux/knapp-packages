. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh

build_package()
{
	set -- -de -Dprefix="$PREFIX" -Dcc="$CC" -Doptimize="$CFLAGS" -Dman1dir=none -Dman3dir=none

	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'quiet')
				set -- "$@" -s
				;;
			'man-pages')
				set -- "$@" -Dman1dir="$PREFIX/share/man/man1" -Dman3dir="$PREFIX/share/man/man3"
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
	./Configure "$@" || exit 1
	sed -i 's|"$| -D_GNU_SOURCE"|' cflags
	make "-j$JOBS" || exit 1

	date '+%Y-%m-%d %H:%M:%S' > "$BUILD_LOGS/date"
}

# Overwriting the lib.sh install_package

install_package()
{
	cd "$TARGET" || exit 1
	target=install.perl
	grep -qw 'man-pages' "$BUILD_LOGS/build_attributes" && target=install
	if ! DESTDIR="$DESTDIR" make "$target"; then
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
