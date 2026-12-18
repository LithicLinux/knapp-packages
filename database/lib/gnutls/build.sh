. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh

build_package()
{	
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" --disable-silent-rules --disable-largefile --disable-doc --disable-manpages --disable-tools --disable-cxx --disable-dyn-ncrypt --disable-heartbeat-support --disable-alpn-support --disable-srp-authentication --disable-psk-authentication --disable-anon-authentication --disable-dhe --disable-ecdhe --disable-gost --disable-cryptodev --disable-afalg --disable-ktls --disable-ocsp --disable-gtk-doc --disable-gtk-doc-html --disable-gtk-doc-pdf --disable-nls --disable-rpath --disable-libdane --disable-guile --without-nettle-mini --without-included-libtasn1 --without-included-unistring --without-idn --without-p11-kit --without-tpm2 --without-tpm --without-zlib --without-brotli --without-zstd --disable-bash-tests --disable-tests --disable-valgrind-tests --disable-full-test-suite --disable-sha1-support --disable-openssl-compatibility

	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'silent-rules')
				set -- "$@" --enable-silent-rules
				;;
			'largefile')
				set -- "$@" --enable-largefile
				;;
			'doc')
				set -- "$@" --enable-doc
				;;
			'manpages')
				set -- "$@" --enable-manpages
				;;
			'tools')
				set -- "$@" --enable-tools
				;;
			'cxx')
				set -- "$@" --enable-cxx
				;;
			'dyn-ncrypt')
				set -- "$@" --enable-dyn-ncrypt
				;;
			'heartbeat-support')
				set -- "$@" --enable-heartbeat-support
				;;
			'alpn-support')
				set -- "$@" --enable-alpn-support
				;;
			'srp-authentication')
				set -- "$@" --enable-srp-authentication
				;;
			'psk-authentication')
				set -- "$@" --enable-psk-authentication
				;;
			'anon-authentication')
				set -- "$@" --enable-anon-authentication
				;;
			'dhe')
				set -- "$@" --enable-dhe
				;;
			'ecdhe')
				set -- "$@" --enable-ecdhe
				;;
			'gost')
				set -- "$@" --enable-gost
				;;
			'cryptodev')
				set -- "$@" --enable-cryptodev
				;;
			'afalg')
				set -- "$@" --enable-afalg
				;;
			'ktls')
				set -- "$@" --enable-ktls
				;;
			'ocsp')
				set -- "$@" --enable-ocsp
				;;
			'gtk-doc')
				set -- "$@" --enable-gtk-doc
				;;
			'gtk-doc-html')
				set -- "$@" --enable-gtk-doc-html
				;;
			'gtk-doc-pdf')
				set -- "$@" --enable-gtk-doc-pdf
				;;
			'nls')
				set -- "$@" --enable-nls
				;;
			'rpath')
				set -- "$@" --enable-rpath
				;;
			'libdane')
				set -- "$@" --enable-libdane
				;;
			'guile')
				set -- "$@" --enable-guile
				;;
			'nettle-mini')
				set -- "$@" --with-nettle-mini
				;;
			'included-libtasn1')
				set -- "$@" --with-included-libtasn1
				;;
			'included-unistring')
				set -- "$@" --with-included-unistring
				;;
			'idn')
				set -- "$@" --with-idn
				;;
			'p11-kit')
				set -- "$@" --with-p11-kit
				;;
			'tpm2')
				set -- "$@" --with-tpm2
				;;
			'tpm')
				set -- "$@" --with-tpm
				;;
			'zlib')
				set -- "$@" --with-zlib
				;;
			'brotli')
				set -- "$@" --with-brotli
				;;
			'zstd')
				set -- "$@" --with-zstd
				;;
			'bash-tests')
				set -- "$@" --enable-bash-tests
				;;
			'tests')
				set -- "$@" --enable-tests
				;;
			'valgrind-tests')
				set -- "$@" --enable-valgrind-tests
				;;
			'full-test-suite')
				set -- "$@" --enable-full-test-suite
				;;
			'openssl-compatibility')
				set -- "$@" --enable-openssl-compatibility
				;;
			'sha1-support')
				set -- "$@" --enable-sha1-support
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
