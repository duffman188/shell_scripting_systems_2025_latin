#!/bin/bash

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

