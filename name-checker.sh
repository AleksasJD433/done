#!/usr/bin/env bash

hello()
{
echo "Labas, $1"
}
goodbye()
{
echo "Viso gero, $1";
}

if [[ $# == 0 ]]; then
	echo "Pateikti bent viena varda" >&2
	exit 1
fi

for name in $@; do
	case "$name" in
		[DdBb]*) hello "$name";;
		*) goodbye "$name";;
	esac
done

