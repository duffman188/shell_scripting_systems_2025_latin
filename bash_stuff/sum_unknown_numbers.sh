#!/bin/bash

if [[ $# -eq 0 ]]; then
echo "Usage $0 number1 [number2...numberN]"
exit 1

fi

sum=o

for num in "$@"; do

if ! [[ "$num" =~ ^-?[0-9]*\.?[0-9]+$ ]]; then
echo "not a valid number"

continue

fi

sum=$(echo "$sum + $num" | bc)

done

echo "The sum is $sum"
