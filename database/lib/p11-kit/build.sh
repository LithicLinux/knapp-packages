. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh

build_package()
{	
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" --disable-silent-rules --disable-nls --disable-rpath --disable-env-override-paths --disable-strict --disable-doc --disable-doc-html --disable-doc-pdf --disable-coverage --without-libtasn1 --without-libffi --without-bash-completion --disable-trust-module --without-systemd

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
			'nls')
				set -- "$@" --enable-nls
				;;
			'rpath')
				set -- "$@" --enable-rpath
				;;
			'env-override-paths')
				set -- "$@" --enable-env-override-paths
				;;
			'strict')
				set -- "$@" --enable-strict
				;;
			'doc')
				set -- "$@" --enable-doc
				;;
			'doc-html')
				set -- "$@" --enable-doc-html
				;;
			'doc-pdf')
				set -- "$@" --enable-doc-pdf
				;;
			'coverage')
				set -- "$@" --enable-coverage
				;;
			'libtasn1')
				set -- "$@" --with-libtasn1
				;;
			'libffi')
				set -- "$@" --with-libffi
				;;
			'bash-completion')
				set -- "$@" --with-bash-completion
				;;
			'trust-module')
				set -- "$@" --enable-trust-module
				;;
			'systemd')
				set -- "$@" --with-systemd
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
