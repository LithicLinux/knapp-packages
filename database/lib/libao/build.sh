. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh

build_package()
{	
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" --without-x --disable-roar-default-slp --disable-wmm --disable-esd --disable-esdtest --disable-alsa --disable-alsa-mmap --disable-broken-oss --disable-arts --disable-nas --disable-pulse --disable-silent-rules

	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	AUDIO=''

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'x')
				set -- "$@" --with-x
				;;
			'roar-default-slp')
				set -- "$@" --enable-roar-default-slp
				;;
			'wmm')
				set -- "$@" --enable-wmm
				;;
			'esd')
				set -- "$@" --enable-esd
				;;
			'esdtest')
				set -- "$@" --enable-esdtest
				;;
			'alsa')
				set -- "$@" --enable-alsa
				;;
			'alsa-mmap')
				set -- "$@" --enable-alsa-mmap
				;;
			'broken-oss')
				set -- "$@" --enable-broken-oss
				;;
			'arts')
				set -- "$@" --enable-arts
				;;
			'nas')
				set -- "$@" --enable-nas
				;;
			'pulse')
				set -- "$@" --enable-pulse
				;;
			'silent-rules')
				set -- "$@" --enable-silent-rules
				;;
			*)
				printf "build_package: ERROR: unrecognized attribute '%s' for '%s'\n" "$attribute" "$PACKAGE_NAME"
				reset_logs
				exit 1
				;;
		esac
		printf '%s ' "$attribute" >> "$BUILD_LOGS/build_attributes"
	done

	[ -n "$AUDIO" ] && set -- "$@" --with-audio="${AUDIO#,}"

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
