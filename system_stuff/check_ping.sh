#!/bin/bash
ip="$1"
if ping -c 1 -W 1 "$ip" &>/dev/null; then
    echo "$ip is alive"
else
 echo ''  
fi

