#!/usr/bin/env bash

# Skriptas blogai paleistas
if [[ $# != 2 ]]; then
	echo "naudojimas: ./dalyba.sh <skaicius> <skaicius>" >&2
	exit 2
fi

# Klaida , kai dalyba is nulio
if [[ $2 == 0 ]]; then
	echo "Negalime dalinti is nulio" 
	exit 1
fi

# resultato skaiciavimas kai nera klaidos
echo $(($1 / $2))
