check_cmd() {
	state=0
	for cmd in "${@}" ; do
		if ! command -v "${cmd}" ; then
			echo "-> command \"${cmd}\" not found <-"
			state=1
		fi
	done
	[ "${state}" -ne 0 ] && return 1
}
