# info.sh

PACKAGE_NAME='lib/libtasn1'
DESCRIPTION='Libtasn1 is the ASN.1 library used by GnuTLS, p11-kit and some other packages. It was originally written by Fabio Fiorina, and now maintained as a GNU package.'

TARGET='libtasn1'
VERSION='4.9'
SOURCES="
https://ftpmirror.gnu.org/libtasn1/libtasn1-${VERSION}.tar.gz
https://mirrors.kernel.org/gnu/libtasn1/libtasn1-${VERSION}.tar.gz
https://mirrors.tuna.tsinghua.edu.cn/gnu/libtasn1/libtasn1-${VERSION}.tar.gz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='silent-rules largefile doc gtk-doc gtk-doc-html gtk-doc-pdf valgrind-tests'
