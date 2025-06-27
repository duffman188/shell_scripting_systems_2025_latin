#!/bin/bash


echo "Enter your math problem: "
read num1 op num2
if [ "$op" = "+" ]; then
    result=$((num1 + num2))
elif [ "$op" = "-" ]; then
    result=$((num1 - num2))
elif [ "$op" = "*" ]; then
    result=$((num1 * num2))
elif [ "$op" = "/" ]; then
    result=$((num1 / num2))
fi

echo "Result is : $result"

