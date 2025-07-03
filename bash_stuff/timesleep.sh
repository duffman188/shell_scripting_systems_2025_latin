#!/bin/bash

var1=$(date +%s)
echo $var1
sleep 10
echo $var2
var2=$(date +%s)
result=$(($var2-$var1))
echo $result

exit 0
