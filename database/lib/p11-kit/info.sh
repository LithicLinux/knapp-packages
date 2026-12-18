# info.sh

PACKAGE_NAME='lib/p11-kit'
DESCRIPTION='Provides a way to load and enumerate PKCS#11 modules. Provides a standard configuration setup for installing PKCS#11 modules in such a way that they are discoverable.'

TARGET='p11-kit'
VERSION='0.26.6'
SOURCES="
https://github.com/p11-glue/p11-kit/releases/download/${VERSION}/p11-kit-${VERSION}.tar.xz
"

BUILD_LOGS="/var/cache/knapp/installed/$PACKAGE_NAME"
BUILD_ATTRIBUTES='silent-rules nls rpath env-override-paths strict doc doc-html doc-pdf coverage libtasn1 libffi bash-completion trust-module systemd'
