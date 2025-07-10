#!/bin/bash


var1="Adrian is cool" 
var2="Adrian"
if [[ "$var1" == *"$var2"* ]]; then
    echo "$var2 is a substring of $var1"
fi


