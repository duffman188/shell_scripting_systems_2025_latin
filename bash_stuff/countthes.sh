#!/bin/bash

total_count=0

while IFS= read -r line; do
  count=$(echo "$line" | grep -o -i -w "the" | wc -l)

  if [[ "$count" -gt 0 ]]; then
    echo "$line"
    echo "→ Number of 'the's in line: $count"
    echo
  fi

  total_count=$((total_count + count))
done < alice.txt

echo "==============================="
echo "Total number of 'the's in file: $total_count"

