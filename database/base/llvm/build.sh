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

	cmake -S llvm -B build -G Ninja \
		-DCMAKE_BUILD_TYPE=Release \
		-DCMAKE_INSTALL_PREFIX=/usr \
		-DLLVM_ENABLE_PROJECTS='clang;lld' \
		-DLLVM_DEFAULT_TARGET_TRIPLE=x86_64-unknown-linux-musl \
		-DCLANG_DEFAULT_RTLIB=compiler-rt \
		-DCLANG_DEFAULT_UNWINDLIB=libunwind \
		-DCLANG_DEFAULT_LINKER=lld \
		-DCMAKE_C_COMPILER=clang \
		-DCMAKE_CXX_COMPILER=clang++ \
		-DLLVM_LIBDIR_SUFFIX=64 \
		-DLLVM_ENABLE_ZLIB=OFF \
		-DLLVM_ENABLE_ZSTD=OFF \
		-DLLVM_USE_LINKER=lld \
		-DLLVM_TARGETS_TO_BUILD=X86 \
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
	if ! DESTDIR=$DESTDIR ninja install; then
		printf "install_package: ERROR: failed to install '%s'\n" "$PACKAGE_NAME"
		reset_logs
		exit 1
	fi
	
	ln -sfv clang /usr/bin/cc
	ln -sfv clang /usr/bin/gcc
	ln -sfv clang++ /usr/bin/c++
	ln -sfv clang++ /usr/bin/g++
	ln -sfv clang-cpp /usr/bin/cpp

	ln -sfv llvm-ar /usr/bin/ar
	ln -sfv llvm-nm /usr/bin/nm
	ln -sfv llvm-ranlib /usr/bin/ranlib
	ln -sfv llvm-objdump /usr/bin/objdump
	ln -sfv llvm-objcopy /usr/bin/objcopy
	ln -sfv llvm-strip /usr/bin/strip
	ln -sfv llvm-readelf /usr/bin/readelf
	ln -sfv llvm-size /usr/bin/size
	ln -sfv llvm-strings /usr/bin/strings
	ln -sfv llvm-addr2line /usr/bin/addr2line
	ln -sfv llvm-cxxfilt /usr/bin/c++filt
	ln -sfv ld.lld /usr/bin/ld

	d=/usr/lib64/clang/23/lib/x86_64-unknown-linux-musl
	mkdir -p $d
	ln -sfv /usr/lib/linux/libclang_rt.builtins-x86_64.a "$d/libclang_rt.builtins.a"
	ln -sfv /usr/lib/linux/clang_rt.crtbegin-x86_64.o "$d/clang_rt.crtbegin.o"
	ln -sfv /usr/lib/linux/clang_rt.crtend-x86_64.o "$d/clang_rt.crtend.o"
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
