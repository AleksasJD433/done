#!/usr/bin/env bash
if [[ -n $1 ]]; then
	name=$1
else
	read -p "irasykite savo varda: " name
fi

echo "Labas, $name!"
