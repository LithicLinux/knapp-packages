# info.sh

PACKAGE_NAME='build/texinfo'
DESCRIPTION='Texinfo is a typesetting syntax used for generating documentation in both on-line and printed form (creating filetypes as dvi, html, pdf, etc., and a specific hypertext format, Info) with a single source file.'

TARGET='automake'
VERSION='7.3'
SOURCES="
https://ftpmirror.gnu.org/texinfo/texinfo-${VERSION}.tar.xz
https://mirrors.kernel.org/gnu/texinfo/texinfo-${VERSION}.tar.xz
https://mirrors.tuna.tsinghua.edu.cn/gnu/texinfo/texinfo-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='silent-rules rpath nls perl-xs xs-perl-libintl c-texi2any perl-api-texi-build year2038'
