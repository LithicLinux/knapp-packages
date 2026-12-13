. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh

build_package()
{	
	set -- PREFIX="$PREFIX" CC="$CC" CFLAGS="$CFLAGS"
	
	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			*)
				printf "build_package: ERROR: unrecognized attribute '%s' for '%s'\n" "$attribute" "$PACKAGE_NAME"
				reset_logs
				exit 1
				;;
		esac
		printf '%s ' "$attribute" >> "$BUILD_LOGS/build_attributes"
	done

	cd "$TARGET" || exit 1

	make defconfig || exit 1
	
	# Patches
	
	sed -i 's|CONFIG_TC=y|CONFIG_TC=n|' .config
	sed -i 's|# CONFIG_STATIC is not set|CONFIG_STATIC=y|' .config

	make "-j$JOBS" "$@" || exit 1

	date '+%Y-%m-%d %H:%M:%S' > "$BUILD_LOGS/date"
}

# Overwriting the lib.sh install_package

install_package()
{
	cd "$TARGET" || exit 1
	if ! make install DESTDIR="$DESTDIR" PREFIX="$PREFIX"; then
		printf "install_package: ERROR: failed to install '%s'\n" "$PACKAGE_NAME"
		reset_logs
		exit 1
	fi
	
	mkdir -p $DESTDIR$PREFIX/bin || exit 1
	install -m 755 busybox $DESTDIR$PREFIX/bin/busybox || exit 1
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
