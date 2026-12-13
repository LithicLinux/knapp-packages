# info.sh

PACKAGE_NAME='editor/nano'
DESCRIPTION='Nano is a small and simple text editor for use on the terminal.'

TARGET='nano'
VERSION='9.3'
SOURCES="
https://www.nano-editor.org/dist/v9/nano-${VERSION}.tar.xz
https://mirrors.kernel.org/gnu/nano/nano-${VERSION}.tar.xz
https://ftp.gnu.org/gnu/nano/nano-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='silent-rules debug tiny altrcname year2038 libmagic nls rpath browser color comment extra formatter help histories justify linter linenumbers mouse multibuffer nanorc operatingdir speller tabcomp wordcomp wrapping utf8'
