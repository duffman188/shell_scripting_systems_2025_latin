#!/bin/bash

function add {
  echo $(($1 + $2))
}

function mult {
  echo $(($1 * $2))
}

# Check which function to call based on the first argument
if [[ "$1" == "add" ]]; then
  add "$2" "$3"
elif [[ "$1" == "mult" ]]; then
  mult "$2" "$3"
else
  echo "Usage: $0 {add|mult} num1 num2"
fi

exit 0

