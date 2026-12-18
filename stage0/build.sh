#!/bin/sh

set -ea

readonly MOD="${1:-build}"

# Load base shell scripts.
for f in "./conf.sh" "./scripts/libshutil/check.sh" "./scripts/libshutil/fmt.sh" ; do
	if [ -f "${f}" ] ; then
		. "${f}"
	else
		echo "File not found: ${f}."
		exit 1
	fi
done

# Defaulting.
[ -z "${CC}" ] && CC="cc"

# Check base tools if installed.
check_cmd "${CC}"

# Load subscript, you can add your thing over there.
if [ -f "./scripts/${MOD}.sh" ] ; then
	[ -n "${2}" ] && shift
	. "./scripts/${MOD}.sh" "${@}"
else
	print_err "\"${MOD}\" is an unknown module."
	exit 1
fi
