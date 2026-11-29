#!/usr/bin/env bash

while [[ -f file.txt ]]; do
	echo "file.txt egzistuoja aplankale"
	sleep 1
done

echo "file is gone"
