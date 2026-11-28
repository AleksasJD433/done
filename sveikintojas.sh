#!/usr/bin/env bash
greet() {
	local name
	read -p "iveskite varda: " name
	echo "Labas, $name!"
}

if [[ -n $1 ]]; then
	for name in "$@"; do
	  echo "Labas, $name!"
	done
else
	greet
fi



