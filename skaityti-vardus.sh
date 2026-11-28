#!/usr/bin/env bash

fileread()
{
 while read -r line; do
        echo "Perskaityta: $line"
  done
}

if ! [[ -f "vardai.txt" ]]; then
	echo "failo nera" >&2
	exit 1
else
 cat vardai.txt | fileread
fi


