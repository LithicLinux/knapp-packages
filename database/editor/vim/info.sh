# info.sh

PACKAGE_NAME='editor/vim'
DESCRIPTION='Vim is a highly configurable text editor built to make creating and changing any kind of text very efficient. It is included as "vi" with most UNIX systems and with Apple OS X.'

TARGET='vim'
VERSION='9.2'
SOURCES="
https://github.com/vim/vim/archive/refs/tags/v${VERSION}.0000.tar.gz
https://ftp.nluug.nl/pub/vim/unix/vim-${VERSION}.tar.gz
https://fossies.org/linux/misc/vim-${VERSION}.0000.tar.gz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='wayland x lua luajit cscope multibyte xim fontset year2038'
