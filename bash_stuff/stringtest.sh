#!/bin/bash

if [[ $# != 2 ]]; then
echo "There are not enough arguments"
exit 1
fi


var1=$1

var2=$2

if [[ var2 < var2 ]]; then
echo "$var1 come before $var2"

else

echo "$var2 comes after $var1"

fi

if [[ $1 == "joe" ]]; then
    echo "the first string matches"
else
    echo "the first string doesn't match"
fi

if [[ $2 == "schmoe" ]]; then
    echo "the second string matches"
else
    echo "the second string doesn't match"
fi

exit 0

