#!/bin/bash

PS4=$"\033[31m[debug]\033[0m:"
set -x

first_name="john"
last_name="eddy"

full_name="$first_name $last_name"

if [[ $first_name == "john" ]]; then
	echo "O hello john"
fi
echo "Hello $full_name!"
