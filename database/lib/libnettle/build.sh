. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh

build_package()
{	
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS -fPIC" --disable-assembler --disable-static --enable-shared --enable-pic --disable-gcov --disable-documentation --disable-fat --disable-arm-neon --disable-x86-aesni --disable-x86-sha-ni --enable-mini-gmp --disable-ld-version-script --enable-openssl --disable-arm64-crypto --disable-x86-pclmul --disable-power-crypto-ext --disable-power-altivec --disable-power9 --disable-s390x-vf --disable-s390x-msa --disable-extra-asserts

	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'assembler')
				set -- "$@" --enable-assembler
				;;
			'static')
				set -- "$@" --enable-static
				;;
			'gcov')
				set -- "$@" --enable-gcov
				;;
			'documentation')
				set -- "$@" --enable-documentation
				;;
			'fat')
				set -- "$@" --enable-fat
				;;
			'arm-neon')
				set -- "$@" --enable-arm-neon
				;;
			'arm64-crypto')
				set -- "$@" --enable-arm64-crypto
				;;
			'x86-aesni')
				set -- "$@" --enable-x86-aesni
				;;
			'x86-sha-ni')
				set -- "$@" --enable-x86-sha-ni
				;;
			'x86-pclmul')
				set -- "$@" --enable-x86-pclmul
				;;
			'power-crypto-ext')
				set -- "$@" --enable-power-crypto-ext
				;;
			'power-altivec')
				set -- "$@" --enable-power-altivec
				;;
			'power9')
				set -- "$@" --enable-power9
				;;
			's390x-vf')
				set -- "$@" --enable-s390x-vf
				;;
			's390x-msa')
				set -- "$@" --enable-s390x-msa
				;;
			'extra-asserts')
				set -- "$@" --enable-extra-asserts
				;;
			'no-mini-gmp')
				set -- "$@" --disable-mini-gmp
				;;
			'ld-version-script')
				set -- "$@" --enable-ld-version-script
				;;
			'no-shared')
				set -- "$@" --disable-shared
				;;
			'no-pic')
				set -- "$@" --disable-pic
				;;
			'no-openssl')
				set -- "$@" --disable-openssl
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
