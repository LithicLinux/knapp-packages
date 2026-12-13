#!/bin/sh

# Must be the same as knapp-manager install, don't change

readonly RECIPES_DIR='/usr/share/knapp/database'
readonly PATCHES_DIR='/usr/share/knapp/patches'

# Checking for root

if [ "$(id -u)" -ne 0 ]; then
	printf 'install.sh: ERROR: this script requires root privileges\n'
	exit 1
fi

# Checking if knapp exists

if [ ! -e /usr/bin/knapp-packages ] || [ ! -e /usr/lib/knapp/lib.sh ]; then
	printf "install.sh: ERROR: couldn't check if knapp-manager is installed, are you sure it's installed?\n"
	exit 1
fi

# Creating directories

if ! mkdir -p "$RECIPES_DIR"; then
	printf "install.sh: ERROR: failed to create '%s'\n" "$RECIPES_DIR"
	exit 1
fi

if ! mkdir -p "$PATCHES_DIR"; then
	printf "install.sh: ERROR: failed to create '%s'\n" "$PATCHES_DIR"
	exit 1
fi

# Installing database

if ! cp -R database/. $RECIPES_DIR; then
	printf "install.sh: ERROR: failed to install 'database'\n"
	exit 1
fi

# Installing patches

if ! cp -R patches/. $PATCHES_DIR; then
	printf "install.sh: ERROR: failed to install 'patches'\n"
	exit 1
fi

printf 'install.sh: successfully installed knapp-packages!\n'
