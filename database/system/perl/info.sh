# info.sh

PACKAGE_NAME='system/perl'
DESCRIPTION='Perl is a highly capable, feature-rich programming language with over 38 years of development.'

TARGET='perl'
VERSION='5.44.0'
SOURCES="
https://www.cpan.org/src/5.0/perl-${VERSION}.tar.gz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='quiet no-man-pages' 
