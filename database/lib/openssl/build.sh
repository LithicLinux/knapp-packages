. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh

build_package()
{	
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" no-asan no-asm no-brotli no-acvp-tests no-allocfail-tests no-apps enable-argon2 no-async no-brotli-dynamic enable-buildtest-c++ no-bulk no-crypto-mdebug no-docs no-demos no-h3demo enable-http no-legacy no-msan enable-secure-memory enable-seed no-shared no-zstd no-zlib no-zlib-dynamic no-zstd-dynamic
	
	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'acvp-tests') set -- "$@" enable-acvp-tests ;;
			'allocfail-tests') set -- "$@" enable-allocfail-tests ;;
			'apps') set -- "$@" enable-apps ;;
			'no-argon2') set -- "$@" no-argon2 ;;
			'aria') set -- "$@" enable-aria ;;
			'no-aria') set -- "$@" no-aria ;;
			'asan') set -- "$@" enable-asan ;;
			'asm') set -- "$@" enable-asm ;;
			'async') set -- "$@" enable-async ;;
			'autoload-config') set -- "$@" enable-autoload-config ;;
			'no-autoload-config') set -- "$@" no-autoload-config ;;
			'brotli') set -- "$@" enable-brotli ;;
			'brotli-dynamic') set -- "$@" enable-brotli-dynamic ;;
			'no-buildtest-c++') set -- "$@" no-buildtest-c++ ;;
			'bulk') set -- "$@" enable-bulk ;;
			'camellia') set -- "$@" enable-camellia ;;
			'no-camellia') set -- "$@" no-camellia ;;
			'cmp') set -- "$@" enable-cmp ;;
			'no-cmp') set -- "$@" no-cmp ;;
			'cms') set -- "$@" enable-cms ;;
			'no-cms') set -- "$@" no-cms ;;
			'comp') set -- "$@" enable-comp ;;
			'no-comp') set -- "$@" no-comp ;;
			'crypto-mdebug') set -- "$@" enable-crypto-mdebug ;;
			'ct') set -- "$@" enable-ct ;;
			'no-ct') set -- "$@" no-ct ;;
			'default-thread-pool') set -- "$@" enable-default-thread-pool ;;
			'no-default-thread-pool') set -- "$@" no-default-thread-pool ;;
			'demos') set -- "$@" enable-demos ;;
			'des') set -- "$@" enable-des ;;
			'no-des') set -- "$@" no-des ;;
			'docs') set -- "$@" enable-docs ;;
			'dtls') set -- "$@" enable-dtls ;;
			'no-dtls') set -- "$@" no-dtls ;;
			'dtls1') set -- "$@" enable-dtls1 ;;
			'no-dtls1') set -- "$@" no-dtls1 ;;
			'ec2m') set -- "$@" enable-ec2m ;;
			'no-ec2m') set -- "$@" no-ec2m ;;
			'ech') set -- "$@" enable-ech ;;
			'no-ech') set -- "$@" no-ech ;;
			'fips') set -- "$@" enable-fips ;;
			'no-fips') set -- "$@" no-fips ;;
			'gost') set -- "$@" enable-gost ;;
			'no-gost') set -- "$@" no-gost ;;
			'h3demo') set -- "$@" enable-h3demo ;;
			'no-http') set -- "$@" no-http ;;
			'idea') set -- "$@" enable-idea ;;
			'no-idea') set -- "$@" no-idea ;;
			'ktls') set -- "$@" enable-ktls ;;
			'no-ktls') set -- "$@" no-ktls ;;
			'legacy') set -- "$@" enable-legacy ;;
			'ml-dsa') set -- "$@" enable-ml-dsa ;;
			'no-ml-dsa') set -- "$@" no-ml-dsa ;;
			'ml-kem') set -- "$@" enable-ml-kem ;;
			'no-ml-kem') set -- "$@" no-ml-kem ;;
			'msan') set -- "$@" enable-msan ;;
			'ocsp') set -- "$@" enable-ocsp ;;
			'no-ocsp') set -- "$@" no-ocsp ;;
			'psk') set -- "$@" enable-psk ;;
			'no-psk') set -- "$@" no-psk ;;
			'quic') set -- "$@" enable-quic ;;
			'no-quic') set -- "$@" no-quic ;;
			'rc4') set -- "$@" enable-rc4 ;;
			'no-rc4') set -- "$@" no-rc4 ;;
			'rdrand') set -- "$@" enable-rdrand ;;
			'no-rdrand') set -- "$@" no-rdrand ;;
			'sctp') set -- "$@" enable-sctp ;;
			'no-sctp') set -- "$@" no-sctp ;;
			'no-secure-memory') set -- "$@" no-secure-memory ;;
			'no-seed') set -- "$@" no-seed ;;
			'shared') set -- "$@" enable-shared ;;
			'slh-dsa') set -- "$@" enable-slh-dsa ;;
			'no-slh-dsa') set -- "$@" no-slh-dsa ;;
			'sm2') set -- "$@" enable-sm2 ;;
			'no-sm2') set -- "$@" no-sm2 ;;
			'sm3') set -- "$@" enable-sm3 ;;
			'no-sm3') set -- "$@" no-sm3 ;;
			'sm4') set -- "$@" enable-sm4 ;;
			'no-sm4') set -- "$@" no-sm4 ;;
			'sock') set -- "$@" enable-sock ;;
			'no-sock') set -- "$@" no-sock ;;
			'srp') set -- "$@" enable-srp ;;
			'no-srp') set -- "$@" no-srp ;;
			'ssl-trace') set -- "$@" enable-ssl-trace ;;
			'no-ssl-trace') set -- "$@" no-ssl-trace ;;
			'tests') set -- "$@" enable-tests ;;
			'no-tests') set -- "$@" no-tests ;;
			'tfo') set -- "$@" enable-tfo ;;
			'no-tfo') set -- "$@" no-tfo ;;
			'thread-pool') set -- "$@" enable-thread-pool ;;
			'no-thread-pool') set -- "$@" no-thread-pool ;;
			'threads') set -- "$@" enable-threads ;;
			'no-threads') set -- "$@" no-threads ;;
			'tls1') set -- "$@" enable-tls1 ;;
			'no-tls1') set -- "$@" no-tls1 ;;
			'tls1_1') set -- "$@" enable-tls1_1 ;;
			'no-tls1_1') set -- "$@" no-tls1_1 ;;
			'trace') set -- "$@" enable-trace ;;
			'no-trace') set -- "$@" no-trace ;;
			'weak-ssl-ciphers') set -- "$@" enable-weak-ssl-ciphers ;;
			'no-weak-ssl-ciphers') set -- "$@" no-weak-ssl-ciphers ;;
			'zlib') set -- "$@" enable-zlib ;;
			'zlib-dynamic') set -- "$@" enable-zlib-dynamic ;;
			'zstd') set -- "$@" enable-zstd ;;
			'zstd-dynamic') set -- "$@" enable-zstd-dynamic ;;
			*)
				printf "build_package: ERROR: unrecognized attribute '%s' for '%s'\n" "$attribute" "$PACKAGE_NAME"
				reset_logs
				exit 1
				;;
		esac
		printf '%s ' "$attribute" >> "$BUILD_LOGS/build_attributes"
	done

	cd "$TARGET" || exit 1
	./Configure "$@" || exit 1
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
