. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh

build_package()
{
	set -- --prefix="$PREFIX" -Dmanpages=false -Ddocs=false -Dlogging=false -Ddebug-messages=false -Dopenssl=disabled -Dzstd=disabled -Dxz=disabled -Dzlib=disabled -Dbuild-tests=false -Dtools=true

	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'manpages')
				set -- "$@" -Dmanpages=true
				;;
			'docs')
				set -- "$@" -Ddocs=true
				;;
			'logging')
				set -- "$@" -Dlogging=true
				;;
			'debug-messages')
				set -- "$@" -Ddebug-messages=true
				;;
			'openssl')
				set -- "$@" -Dopenssl=enabled
				;;
			'zstd')
				set -- "$@" -Dzstd=enabled
				;;
			'xz')
				set -- "$@" -Dxz=enabled
				;;
			'zlib')
				set -- "$@" -Dzlib=enabled
				;;
			'build-tests')
				set -- "$@" -Dbuild-tests=true
				;;
			'no-tools')
				set -- "$@" -Dtools=false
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
	CC="$CC" CFLAGS="$CFLAGS" meson setup build "$@" || exit 1
	cd build || exit 1
	ninja "-j$JOBS" || exit 1

	date '+%Y-%m-%d %H:%M:%S' > "$BUILD_LOGS/date"
}

# Overwriting the lib.sh install_package

install_package()
{
	cd "$TARGET/build" || exit 1
	if ! DESTDIR="$DESTDIR" ninja install; then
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
