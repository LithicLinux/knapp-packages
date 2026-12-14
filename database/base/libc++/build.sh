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

	cmake -S runtimes -B build -G Ninja \
		-DCMAKE_BUILD_TYPE=Release \
		-DCMAKE_INSTALL_PREFIX=$PREFIX \
		-DLLVM_ENABLE_RUNTIMES="libcxx;libcxxabi;libunwind;compiler-rt" \
		-DLLVM_USE_LINKER=lld \
		-DCOMPILER_RT_BUILD_SANITIZERS=OFF \
		-DCOMPILER_RT_BUILD_LIBFUZZER=OFF  \
		-DCOMPILER_RT_BUILD_XRAY=OFF       \
		-DCOMPILER_RT_BUILD_PROFILE=OFF    \
		-DCOMPILER_RT_BUILD_CTX_PROFILE=OFF \
		-DCOMPILER_RT_BUILD_MEMPROF=OFF    \
		-DCOMPILER_RT_BUILD_ORC=OFF        \
		-DLIBCXX_HAS_MUSL_LIBC=ON \
		-DPython3_FIND_ABI="ANY;ANY;ANY;ANY" \
		|| exit 1
	cd build || exit 1
	
	ninja "-j$JOBS" || exit 1

	date '+%Y-%m-%d %H:%M:%S' > "$BUILD_LOGS/date"
}

# Overwriting the lib.sh install_package

install_package()
{
	cd "$TARGET/build" || exit 1
	
	if ! DESTDIR=$DESTDIR ninja install-cxx install-cxxabi install-unwind install-compiler-rt; then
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
