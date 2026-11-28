#!/usr/bin/env bash

process-commands()
{
if [[ $# -eq 0 ]]; then
	echo "Naudojimas: $0 command <komandos>" >&2
	echo "Pavyzdys: $0 command ls" >&2
	exit 2
else
	echo "Komandu skaicius: $#"
	for komanda in "$@"; do
		echo "paleidziama komanda: $komanda"
		"$komanda"
	done
fi
}
process-indexed()
{
 local args=("$@")
if [[ $# == 0 ]]; then
        echo "Naudojimas: $0 index <arguments>" >&2
        exit 2
else
        local IFS=","; echo "found: ${#args[@]} arguments ${args[*]}"
fi
}

pasirinkimas="$1"
shift

case $pasirinkimas in
	command) process-commands "$@";; 
	index) process-indexed "$@";;
	*)
	echo "Nera tokio pasirinkimo" >&2 
	echo "Naudojimas: $0 <command|index> <arguments>" >&2
	exit 2
	;;
esac
