#!/bin/bash

read num1 < number1.txt
read num2 < number2.txt

result=$((num1+num2))
echo $result
