#!/bin/bash

echo "Main program!" $BASH_SUBSHELL
(
 echo "this is a subshell $BASH_SUBSHELL" 

 (
   echo "this is another  subshell $BASH_SUBSHELL " 

   (
      echo "this is a third subshell $BASH_SUBSHELL" 
   )
 )
)

echo "Main program!" $BASH_SUBSHELL
{
 echo "this is a subshell $BASH_SUBSHELL" 
}
{
 echo "this is another  subshell $BASH_SUBSHELL " 
}
{
 echo "this is a third subshell $BASH_SUBSHELL" 
}
exit 0
