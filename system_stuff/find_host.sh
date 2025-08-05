#!/bin/bash

if [[ $# -ne 1 ]]; then
    echo "Usage: $0 <subnet_prefix>  (e.g. 192.168.1)"
    exit 1
fi

subnet="$1"

if ! [[ $subnet =~ ^([0-9]{1,3}\.){2}[0-9]{1,3}$ ]]; then
    echo "Error: Invalid subnet format. Use something like 192.168.1"
    exit 1
fi

for i in {1..254}; do
    (
        ip="${subnet}.$i"
        ping -c 1 -W 1 "$ip" &> /dev/null && echo "$ip is alive!"
    ) &
done

wait

exit 0

