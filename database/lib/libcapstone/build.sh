. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh

build_package()
{	
	set -- -DCMAKE_INSTALL_PREFIX="$PREFIX" -DCAPSTONE_BUILD_SHARED_LIBS=OFF -DCAPSTONE_BUILD_STATIC_LIBS=OFF -DCAPSTONE_DEBUG=OFF -DCMAKE_BUILD_TYPE=Release -DCAPSTONE_SH_SUPPORT=OFF -DCAPSTONE_X86_REDUCE=OFF -DCAPSTONE_X86_SUPPORT=ON -DENABLE_ASAN=OFF

	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'shared')
				set -- "$@" -DCAPSTONE_BUILD_SHARED_LIBS=ON
				;;
			'static')
				set -- "$@" -DCAPSTONE_BUILD_STATIC_LIBS=ON
				;;
			'debug')
				set -- "$@" -DCAPSTONE_DEBUG=ON -DCMAKE_BUILD_TYPE=Debug
				;;
			'sh')
				set -- "$@" -DCAPSTONE_SH_SUPPORT=ON
				;;
			'reduce-x86-instructions')
				set -- "$@" -DCAPSTONE_X86_REDUCE=ON
				;;
			'asan') # tbh i don't even know i would put this attribute
				set -- "$@" -DENABLE_ASAN=OFF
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
	cmake -B build "$@" || exit 1
	CMAKE_BUILD_PARALLEL_LEVEL="$JOBS" cmake --build build || exit 1

	date '+%Y-%m-%d %H:%M:%S' > "$BUILD_LOGS/date"
}

# Overwriting lib.sh install_package

install_package()
{
	cd "$TARGET" || exit 1
	if ! DESTDIR="$DESTDIR" cmake --install build --prefix "$PREFIX"; then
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
