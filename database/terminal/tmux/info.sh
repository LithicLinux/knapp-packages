# info.sh

PACKAGE_NAME='terminal/tmux'
DESCRIPTION='tmux is a free and open-source terminal multiplexer for Unix-like operating systems that lets you create, access and control many terminal sessions from a single screen.'

TARGET='tmux'
VERSION='3.8'
SOURCES="
https://github.com/tmux/tmux/releases/download/${VERSION}/tmux-${VERSION}.tar.gz
https://sourceforge.net/projects/tmux.mirror/files/${VERSION}/tmux-${VERSION}.tar.gz/download
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='silent-rules fuzzing debug optimizations asan static utempter utf8proc cgroups sixel jemalloc'
