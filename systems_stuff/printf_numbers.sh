#!/bin/bash

if [[ $# -ne 1 ]]; then
    echo "Usage: $0 <number_of_digits>"
    exit 1
fi

width=$((10#$1))

if ! [[ "$width" =~ ^[1-9][0-9]*$ ]]; then
    echo "Error: argument must be a positive integer."
    exit 1
fi

for i in {1..100..3}; do
    printf "%0${width}d\n" "$i"
done

exit 0

