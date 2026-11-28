#!/usr/bin/env bash

if [[ $# == 0 ]]; then
	echo "Naudojimas: $0 <vardas|komanda> <argumentas>" >&2
	echo "Pavyzdys: $0 \"Aleksas Dregva\"" >&2
	exit 2
fi

vardas() {
	local vardas
	for vardas in "$@"; do
		echo "Labas, $vardas"
	done
}


cmd=$1
shift

case "$cmd" in
	vardas|komanda)
		if [[ $# == 0 ]]; then
			echo "Naudojimas: $0 $cmd <argumentas>" >&2
			exit 2
		fi ;;
	*) echo "nezinomas pasirinkimas: $cmd"
	exit 1 ;;
esac

case "$cmd" in
	vardas) vardas "$@" ;;
	komanda) echo "pasirinktas komandos rezimas" ;;
esac




#	vardas) echo "pasrinktas vardo rezimas" ;;
#	komanda) echo "pasrinktas komandos rezimas" ;;
#	*) echo "nezinomas pasirinkimas: $1" >&2
#	exit 1 ;;

