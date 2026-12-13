. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh

build_package()
{	
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" --disable-wasm-dynamic-linking --disable-wasm-pthreads --disable-shared --disable-static-libpython-for-interpreter --disable-profiling --disable-gil --disable-pystats --disable-optimizations --disable-bolt --disable-safety --disable-slower-safety --disable-loadable-sqlite-extensions --enable-ipv6 --disable-epoll --disable-test-modules --without-pydebug --without-trace-refs --without-assertions --without-strict-overflow --with-frame-pointers --without-dsymutil --without-address-sanitizer --without-memory-sanitizer --without-undefined-behavior-sanitizer --without-thread-sanitizer --without-system-expat --with-system-libmpdec --with-decimal-contextvar --with-doc-strings --with-mimalloc --with-pymalloc --without-pymalloc-hugepages --with-c-locale-coercion --without-valgrind --without-dtrace --with-computed-gotos --without-tail-call-interp --without-remote-debug

	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'wasm-dynamic-linking')
				set -- "$@" --enable-wasm-dynamic-linking
				;;
			'wasm-pthreads')
				set -- "$@" --enable-wasm-pthreads
				;;
			'shared')
				set -- "$@" --enable-shared
				;;
			'static-libpython-for-interpreter')
				set -- "$@" --enable-static-libpython-for-interpreter
				;;
			'profiling')
				set -- "$@" --enable-profiling
				;;
			'gil')
				set -- "$@" --enable-gil
				;;
			'pystats')
				set -- "$@" --enable-pystats
				;;
			'optimizations')
				set -- "$@" --enable-optimizations
				;;
			'bolt')
				set -- "$@" --enable-bolt
				;;
			'safety')
				set -- "$@" --enable-safety
				;;
			'slower-safety')
				set -- "$@" --enable-slower-safety
				;;
			'loadable-sqlite-extensions')
				set -- "$@" --enable-loadable-sqlite-extensions
				;;
			'no-ipv6')
				set -- "$@" --disable-ipv6
				;;
			'epoll')
				set -- "$@" --enable-epoll
				;;
			'test-modules')
				set -- "$@" --enable-test-modules
				;;
			'pydebug')
				set -- "$@" --with-pydebug
				;;
			'trace-refs')
				set -- "$@" --with-trace-refs
				;;
			'assertions')
				set -- "$@" --with-assertions
				;;
			'strict-overflow')
				set -- "$@" --with-strict-overflow
				;;
			'no-frame-pointers')
				set -- "$@" --without-frame-pointers
				;;
			'dsymutil')
				set -- "$@" --with-dsymutil
				;;
			'address-sanitizer')
				set -- "$@" --with-address-sanitizer
				;;
			'memory-sanitizer')
				set -- "$@" --with-memory-sanitizer
				;;
			'undefined-behavior-sanitizer')
				set -- "$@" --with-undefined-behavior-sanitizer
				;;
			'thread-sanitizer')
				set -- "$@" --with-thread-sanitizer
				;;
			'system-expat')
				set -- "$@" --with-system-expat
				;;
			'no-system-libmpdec')
				set -- "$@" --without-system-libmpdec
				;;
			'no-decimal-contextvar')
				set -- "$@" --without-decimal-contextvar
				;;
			'no-doc-strings')
				set -- "$@" --without-doc-strings
				;;
			'no-mimalloc')
				set -- "$@" --without-mimalloc
				;;
			'no-pymalloc')
				set -- "$@" --without-pymalloc
				;;
			'pymalloc-hugepages')
				set -- "$@" --with-pymalloc-hugepages
				;;
			'no-c-locale-coercion')
				set -- "$@" --without-c-locale-coercion
				;;
			'valgrind')
				set -- "$@" --with-valgrind
				;;
			'dtrace')
				set -- "$@" --with-dtrace
				;;
			'no-computed-gotos')
				set -- "$@" --without-computed-gotos
				;;
			'tail-call-interp')
				set -- "$@" --with-tail-call-interp
				;;
			'remote-debug')
				set -- "$@" --with-remote-debug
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
