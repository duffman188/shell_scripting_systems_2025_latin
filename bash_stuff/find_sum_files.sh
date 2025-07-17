#!/bin/bash

total_bytes=0
file_count=0

# add byte function
add_to_total() {
if [[ -n "$1" ]]; then
total_bytes=$((total_bytes + $1))
    
fi
}

# check for two arguements

if [[ $# -ne 2 ]] then

echo "$0 <pattern> <directory>"
exit 1

fi

pattern="$1"
directory="$2"

# check directory 
if [[ ! -d "$directory" ]]; then
echo "Error: $directory is not valid or doesnt exist"
exit 2
fi

# finding matching files

while IFS= read -r file; do

if [[ -f "$file" ]]; then
size=$(stat -c %s "$file" 2>/dev/null)
add_to_total "$size"

((file_count++))
fi

done < <(find "$directory" -type f -name "$pattern")

echo "Found $file_count $pattern files under directory $directory with a total of $total_bytes"

exit 0
