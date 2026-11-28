#!/usr/bin/env bash

for item in "$@"; do
	echo "Paleidziama komanda: $item"
	"$item"
done
