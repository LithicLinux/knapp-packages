. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh

build_package()
{	
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" --without-emacs --without-git --without-cvs --without-bzip2 --without-xz --without-libsmack --without-selinux --disable-xattr --disable-libasprintf --disable-year2038 --disable-curses --disable-namespacing --disable-openmp --disable-acl --disable-nls --disable-rpath --disable-d --disable-c++ --disable-largefile --disable-java --disable-silent-rules --with-included-regex --enable-option-checking

	if ! mkdir -p "$BUILD_LOGS"; then
		printf "build_package: ERROR: failed to create build logs directory for '%s'\n" "$PACKAGE_NAME"
		exit 1
	fi

	reset_logs

	for attribute in $KNAPP_BUILD_ATTRIBUTES; do
		case "$attribute" in
			'emacs')
				set -- "$@" --with-emacs
				;;
			'git')
				set -- "$@" --with-git
				;;
			'cvs')
				set -- "$@" --with-cvs
				;;
			'bzip2')
				set -- "$@" --with-bzip2
				;;
			'xz')
				set -- "$@" --with-xz
				;;
			'libsmack')
				set -- "$@" --with-libsmack
				;;
			'selinux')
				set -- "$@" --with-selinux
				;;
			'xattr')
				set -- "$@" --enable-xattr
				;;
			'libasprintf')
				set -- "$@" --enable-libasprintf
				;;
			'year2038')
				set -- "$@" --enable-year2038
				;;
			'curses')
				set -- "$@" --enable-curses
				;;
			'namespacing')
				set -- "$@" --enable-namespacing
				;;
			'openmp')
				set -- "$@" --enable-openmp
				;;
			'acl')
				set -- "$@" --enable-acl
				;;
			'nls')
				set -- "$@" --enable-nls
				;;
			'rpath')
				set -- "$@" --enable-rpath
				;;
			'd')
				set -- "$@" --enable-d
				;;
			'c++')
				set -- "$@" --enable-c++
				;;
			'largefile')
				set -- "$@" --enable-largefile
				;;
			'java')
				set -- "$@" --enable-java
				;;
			'silent-rules')
				set -- "$@" --enable-silent-rules
				;;
			'no-included-regex')
				set -- "$@" --without-included-regex
				;;
			'no-option-checking')
				set -- "$@" --disable-option-checking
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
