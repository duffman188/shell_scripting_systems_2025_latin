#!/bin/bash

# Check for exactly 2 arguments
if [[ $# -ne 2 ]]; then
    echo "Must have at least two arguments!"
    exit 1
fi

str1="$1"
str2="$2"

# Check for null (empty) strings
if [[ -z "$str1" ]]; then
    echo "String 1 is null!"
    exit 2
fi

if [[ -z "$str2" ]]; then
    echo "String 2 is null!"
    exit 2
fi

# Compare strings
if [[ "$str1" == "$str2" ]]; then
    echo "Strings are the same"
    exit 0
elif [[ "$str1" < "$str2" ]]; then
    echo "String $str1 comes before $str2"
    exit ${#str1}
else
    echo "String $str2 comes before $str1"
    exit ${#str2}
fi

