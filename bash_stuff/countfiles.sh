#!/bin/bash

total=0

while IFS= read -r line; do
  count=$(echo "$line" | grep -oiw 'the' | wc -l)

  if [ "$count" -gt 0 ]; then
    echo "$line"
    echo "→ Number of 'the's in line: $count"
    echo
    total=$((total + count))
  fi
done < alice.txt

echo "Total number of 'the's in the entire file: $total"

