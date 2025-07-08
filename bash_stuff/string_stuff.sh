#!/bin/bash

var1="gargantuan"


echo $var1
echo ${#var1}

var2=${var1:4:3}


echo $var2
echo ${#var2}

exit 0
