. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh

build_package()
{	
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" --disable-silent-rules --disable-debug --enable-http --enable-ftp --disable-file --disable-ipfs --disable-ldap --disable-ldaps --disable-rtsp --disable-proxy --disable-dict --disable-telnet --disable-tftp --disable-pop3 --disable-imap --disable-smtp --disable-gopher --disable-mqtt --disable-manual --disable-docs --disable-ca-native --disable-ca-search --disable-ca-search-safe --disable-versioned-symbols --disable-sspi --enable-optimize --disable-aws --with-libssh2 --with-libssh --with-ssl --without-libpsl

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
			'debug')
				set -- "$@" --enable-debug
				;;
			'no-http')
				set -- "$@" --disable-http
				;;
			'no-ftp')
				set -- "$@" --disable-ftp
				;;
			'file')
				set -- "$@" --enable-file
				;;
			'ipfs')
				set -- "$@" --enable-ipfs
				;;
			'ldap')
				set -- "$@" --enable-ldap
				;;
			'ldaps')
				set -- "$@" --enable-ldaps
				;;
			'rtsp')
				set -- "$@" --enable-rtsp
				;;
			'proxy')
				set -- "$@" --enable-proxy
				;;
			'dict')
				set -- "$@" --enable-dict
				;;
			'telnet')
				set -- "$@" --enable-telnet
				;;
			'tftp')
				set -- "$@" --enable-tftp
				;;
			'pop3')
				set -- "$@" --enable-pop3
				;;
			'imap')
				set -- "$@" --enable-imap
				;;
			'smtp')
				set -- "$@" --enable-smtp
				;;
			'gopher')
				set -- "$@" --enable-gopher
				;;
			'mqtt')
				set -- "$@" --enable-mqtt
				;;
			'manual')
				set -- "$@" --enable-manual
				;;
			'docs')
				set -- "$@" --enable-docs
				;;
			'ca-native')
				set -- "$@" --enable-ca-native
				;;
			'ca-search')
				set -- "$@" --enable-ca-search
				;;
			'ca-search-safe')
				set -- "$@" --enable-ca-search-safe
				;;
			'versioned-symbols')
				set -- "$@" --enable-versioned-symbols
				;;
			'sspi')
				set -- "$@" --enable-sspi
				;;
			'no-optimize')
				set -- "$@" --disable-optimize
				;;
			'aws')
				set -- "$@" --enable-aws
				;;
			'libpsl')
				set -- "$@" --with-libpsl
				;;
			'no-zstd')
				set -- "$@" --without-zstd
				;;
			'no-brotli')
				set -- "$@" --without-brotli
				;;
			'no-libgsasl')
				set -- "$@" --without-libgsasl
				;;
			'no-libssh2')
				set -- "$@" --without-libssh2
				;;
			'no-ldap')
				set -- "$@" --without-ldap
				;;
			'no-libidn2')
				set -- "$@" --without-libidn2
				;;
			'no-nghttp2')
				set -- "$@" --without-nghttp2
				;;
			'no-ngtcp2')
				set -- "$@" --without-ngtcp2
				;;
			'no-nghttp3')
				set -- "$@" --without-nghttp3
				;;
			'no-quiche')
				set -- "$@" --without-quiche
				;;
			'no-libuv')
				set -- "$@" --without-libuv
				;;
			'no-libssh')
				set -- "$@" --without-libssh
				;;
			'no-ssl')
				set -- "$@" --without-ssl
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
	make "-j$JOBS" "$@" || exit 1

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
