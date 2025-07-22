#!/bin/bash


while IFS= read -r line; do

echo $line | sed -E 's/([0-9]{4}-[0-9]{2}-[0-9]{2}\-).* (Invalid-user [a-zA-Z] z_\- [0-9]+).* from ([0-9]{1,3}) */\1 \2 \3/p'

done < log_data.txt
