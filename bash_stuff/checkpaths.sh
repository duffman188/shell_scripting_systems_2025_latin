#!/bin/bash

for f in /etc/{skel,network,hosts,host,resolv.conf,passwd,shadow}; do

if [ -f "$f" ]; then
    echo "$f is a regular file."
  elif [ -d "$f" ]; then
    echo " $f is a directory."
  elif [ ! -e "$f" ]; then
    echo "$f does not exist."
  else
    echo "$f exists, but is neither a regular file nor a directory."
  fi


done

exit 0

