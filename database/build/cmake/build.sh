. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh

build_package()
{
	set -- --no-system-libs --no-debugger --no-system-cppdap --no-system-curl --no-system-expat --no-system-jsoncpp --no-system-zlib --no-system-bzip2 --no-system-liblzma --no-system-nghttp2 --no-system-zstd --no-system-libarchive --no-system-librhash --no-system-libuv

	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'sphinx-info')
				set -- "$@" --sphinx-info
				;;
			'sphinx-man')
				set -- "$@" --sphinx-man
				;;
			'sphinx-html')
				set -- "$@" --sphinx-html
				;;
			'sphinx-html-copybutton')
				set -- "$@" --sphinx-html-copybutton
				;;
			'sphinx-qthelp')
				set -- "$@" --sphinx-qthelp
				;;
			'sphinx-latexpdf')
				set -- "$@" --sphinx-latexpdf
				;;
			'debugger')
				set -- "$@" --debugger
				;;
			'system-cppdap')
				set -- "$@" --system-cppdap
				;;
			'system-curl')
				set -- "$@" --system-curl
				;;
			'system-expat')
				set -- "$@" --system-expat
				;;
			'system-jsoncpp')
				set -- "$@" --system-jsoncpp
				;;
			'system-zlib')
				set -- "$@" --system-zlib
				;;
			'system-bzip2')
				set -- "$@" --system-bzip2
				;;
			'system-liblzma')
				set -- "$@" --system-liblzma
				;;
			'system-nghttp2')
				set -- "$@" --system-nghttp2
				;;
			'system-zstd')
				set -- "$@" --system-zstd
				;;
			'system-libarchive')
				set -- "$@" --system-libarchive
				;;
			'system-librhash')
				set -- "$@" --system-librhash
				;;
			'system-libuv')
				set -- "$@" --system-libuv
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
