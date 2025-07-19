#!/bin/bash

#check for argument
if [[ $# -ne 3 ]]; then

echo "$0 <filename> <delimiter> <colunm_number>"
exit 1
fi


filename=$1
delimiter=$2
column=$3


if [[ ! -f "$filename" ]]; then
echo "File $file not found."
fi



sum=0
count=0
lowest=1000000
highest=-1
lowest_name=""
highest_name=""



while IFS= read -r line; do
  [[ -z "$line" ]] && continue

# Extract grade and student name
grade=$(echo "$line" | cut -d"$delimiter" -f"$column")
name=$(echo "$line" | cut -d"$delimiter" -f1)




sum=$(echo "$sum + $grade" | bc)
((count++))

low_gr=$(echo "$grade < $lowest" | bc)
hi_gr=$(echo "$grade > $highest" | bc)

if [[ "$low_gr" -eq 1 ]]; then
lowest="$grade"
lowest_name="$name"
fi

if [[ "$hi_gr" -eq 1 ]]; then
highest="$grade"
highest_name="$name"
fi
done < "$filename"



if [[ $count -eq 0 ]]; then
echo "no valid numeric values"
exit 1
fi

mean=$(echo "scale=2; $sum / $count" | bc)

# Outputs

echo "Mean grade is: $mean"
echo "Lowest grade is: $lowest (Student: $lowest_name)"
echo "Highest grade is: $highest (Student: $highest_name)"



