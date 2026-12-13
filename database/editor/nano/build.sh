. "$(dirname "$0")/info.sh"
. /usr/lib/knapp/lib.sh

build_package()
{	
	set -- --prefix="$PREFIX" CC="$CC" CFLAGS="$CFLAGS" --disable-silent-rules --disable-libmagic --disable-nls --disable-rpath --disable-browser --disable-color --disable-comment --disable-extra --disable-formatter --disable-help --disable-histories --disable-justify --disable-linter --disable-linenumbers --disable-mouse --disable-multibuffer --disable-nanorc --disable-operatingdir --disable-speller --disable-tabcomp --disable-wordcomp --disable-wrapping
	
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
			'tiny')
				set -- "$@" --enable-tiny
				;;
			'altrcname')
				set -- "$@" --enable-altrcname
				;;
			'year2038')
				set -- "$@" --enable-year2038
				;;
			'libmagic')
				set -- "$@" --enable-libmagic
				;;
			'nls')
				set -- "$@" --enable-nls
				;;
			'rpath')
				set -- "$@" --enable-rpath
				;;
			'browser')
				set -- "$@" --enable-browser
				;;
			'color')
				set -- "$@" --enable-color
				;;
			'comment')
				set -- "$@" --enable-comment
				;;
			'extra')
				set -- "$@" --enable-extra
				;;
			'formatter')
				set -- "$@" --enable-formatter
				;;
			'help')
				set -- "$@" --enable-help
				;;
			'histories')
				set -- "$@" --enable-histories
				;;
			'justify')
				set -- "$@" --enable-justify
				;;
			'linter')
				set -- "$@" --enable-linter
				;;
			'linenumbers')
				set -- "$@" --enable-linenumbers
				;;
			'mouse')
				set -- "$@" --enable-mouse
				;;
			'multibuffer')
				set -- "$@" --enable-multibuffer
				;;
			'nanorc')
				set -- "$@" --enable-nanorc
				;;
			'operatingdir')
				set -- "$@" --enable-operatingdir
				;;
			'speller')
				set -- "$@" --enable-speller
				;;
			'tabcomp')
				set -- "$@" --enable-tabcomp
				;;
			'wordcomp')
				set -- "$@" --enable-wordcomp
				;;
			'wrapping')
				set -- "$@" --enable-wrapping
				;;
			'utf8')
				set -- "$@" --enable-utf8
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
