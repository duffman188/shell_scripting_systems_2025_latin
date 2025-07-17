#!/bin/bash

function returnglobal {
result=$((1 + 2))

}

function returnsubshell {
result=$((1 + 2))
echo "$result" 
}

retval=$(returnsubshell)
echo $retval


returnglobal

echo $result



