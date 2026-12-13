# info.sh

PACKAGE_NAME='build/python3'
DESCRIPTION='Python is powerful language which runs anywhere, also being friendly, open and easy to learn.'

TARGET='python3'
VERSION='3.15.3'
SOURCES="
https://www.python.org/ftp/python/${VERSION}/Python-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='silent-rules wasm-dynamic-linking wasm-pthreads shared static-libpython-for-interpreter profiling gil pystats optimizations bolt safety slower-safety loadable-sqlite-extensions no-ipv6 epoll test-modules pydebug trace-refs assertions strict-overflow no-frame-pointers dsymutil address-sanitizer memory-sanitizer undefined-behavior-sanitizer thread-sanitizer system-expat no-system-libmpdec no-decimal-contextvar no-doc-strings no-mimalloc no-pymalloc pymalloc-hugepages no-c-locale-coercion valgrind dtrace no-computed-gotos tail-call-interp remote-debug'
