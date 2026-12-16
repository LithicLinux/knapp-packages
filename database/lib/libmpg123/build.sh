. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh

build_package()
{	
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" --with-optimization=0 --disable-components --disable-layer1 --disable-layer2 --disable-debug --disable-xdebug --disable-nagging --disable-gapless --disable-fifo --disable-id3v2 --disable-ntom --disable-downsample --disable-feeder --disable-moreinfo --disable-messages --disable-runtime-tables --disable-new-huffman --disable-int-quality --disable-8bit --disable-32bit --disable-real --disable-equalizer --disable-yasm --disable-ieeefloat --disable-cases --disable-buffer --disable-modules --disable-largefile --disable-feature_report --disable-ipv6 --disable-network

	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	AUDIO=''

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'optimization-1')
				set -- "$@" --with-optimization=1
				;;
			'optimization-2')
				set -- "$@" --with-optimization=2
				;;
			'optimization-3')
				set -- "$@" --with-optimization=3
				;;
			'optimization-4')
				set -- "$@" --with-optimization=4
				;;
			'audio-alsa')
				AUDIO="$AUDIO,alsa"
				;;
			'audio-tinyalsa')
				AUDIO="$AUDIO,tinyalsa"
				;;
			'audio-dummy')
				AUDIO="$AUDIO,dummy"
				;;
			'audio-jack')
				AUDIO="$AUDIO,jack"
				;;
			'audio-oss')
				AUDIO="$AUDIO,oss"
				;;
			'audio-pulse')
				AUDIO="$AUDIO,pulse"
				;;
			'audio-sdl')
				AUDIO="$AUDIO,sdl"
				;;
			'audio-portaudio')
				AUDIO="$AUDIO,portaudio"
				;;
			'audio-sndio')
				AUDIO="$AUDIO,sndio"
				;;
			'cpu-generic')
				set -- "$@" --with-cpu=generic
				;;
			'cpu-generic_nofpu')
				set -- "$@" --with-cpu=generic_nofpu
				;;
			'cpu-generic_dither')
				set -- "$@" --with-cpu=generic_dither
				;;
			'cpu-x86-64')
				set -- "$@" --with-cpu=x86-64
				;;
			'cpu-x86')
				set -- "$@" --with-cpu=x86
				;;
			'cpu-avx')
				set -- "$@" --with-cpu=avx
				;;
			'cpu-sse')
				set -- "$@" --with-cpu=sse
				;;
			'cpu-i586')
				set -- "$@" --with-cpu=i586
				;;
			'cpu-neon64')
				set -- "$@" --with-cpu=neon64
				;;
			'cpu-aarch64')
				set -- "$@" --with-cpu=aarch64
				;;
			'cpu-neon')
				set -- "$@" --with-cpu=neon
				;;
			'cpu-arm_fpu')
				set -- "$@" --with-cpu=arm_fpu
				;;
			'cpu-arm_nofpu')
				set -- "$@" --with-cpu=arm_nofpu
				;;
			'components')
				set -- "$@" --enable-components
				;;
			'programs')
				set -- "$@" --enable-programs
				;;
			'libmpg123')
				set -- "$@" --enable-libmpg123
				;;
			'libout123')
				set -- "$@" --enable-libout123
				;;
			'libout123-modules')
				set -- "$@" --enable-libout123-modules
				;;
			'libsyn123')
				set -- "$@" --enable-libsyn123
				;;
			'layer1')
				set -- "$@" --enable-layer1
				;;
			'layer2')
				set -- "$@" --enable-layer2
				;;
			'debug')
				set -- "$@" --enable-debug
				;;
			'xdebug')
				set -- "$@" --enable-xdebug
				;;
			'nagging')
				set -- "$@" --enable-nagging
				;;
			'gapless')
				set -- "$@" --enable-gapless
				;;
			'fifo')
				set -- "$@" --enable-fifo
				;;
			'id3v2')
				set -- "$@" --enable-id3v2
				;;
			'ntom')
				set -- "$@" --enable-ntom
				;;
			'downsample')
				set -- "$@" --enable-downsample
				;;
			'feeder')
				set -- "$@" --enable-feeder
				;;
			'moreinfo')
				set -- "$@" --enable-moreinfo
				;;
			'messages')
				set -- "$@" --enable-messages
				;;
			'runtime-tables')
				set -- "$@" --enable-runtime-tables
				;;
			'new-huffman')
				set -- "$@" --enable-new-huffman
				;;
			'int-quality')
				set -- "$@" --enable-int-quality
				;;
			'8bit')
				set -- "$@" --enable-8bit
				;;
			'32bit')
				set -- "$@" --enable-32bit
				;;
			'real')
				set -- "$@" --enable-real
				;;
			'equalizer')
				set -- "$@" --enable-equalizer
				;;
			'yasm')
				set -- "$@" --enable-yasm
				;;
			'ieeefloat')
				set -- "$@" --enable-ieeefloat
				;;
			'cases')
				set -- "$@" --enable-cases
				;;
			'buffer')
				set -- "$@" --enable-buffer
				;;
			'modules')
				set -- "$@" --enable-modules
				;;
			'largefile')
				set -- "$@" --enable-largefile
				;;
			'feature_report')
				set -- "$@" --enable-feature_report
				;;
			'ipv6')
				set -- "$@" --enable-ipv6
				;;
			'network')
				set -- "$@" --enable-network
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
