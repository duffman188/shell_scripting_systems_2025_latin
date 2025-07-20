#!/bin/bash
# Combined script generated on Sat Jul 19 12:09:38 PM MDT 2025

### === File: arraysub.sh ===
#!/bin/bash

myarray=("You cannot shake hands with a
clenched fist." "Whoever is happy will make others happy too." "Let
us be grateful to people who make us happy." "Very little is needed to
make a happy life." "Be happy for this moment. This moment is your
life.")

echo ${myarray[*]//happy/sloppy}
exit 
0



### === File: bash_foo.sh ===
#!/bin/bash
grep mouse < alice.txt | grep -vi dormouse | cut -d ' ' -f 3 | tail -n 20 | head -n 5 | tr a-f A-F > bash_fu.txt



### === File: checkpaths.sh ===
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




### === File: combine_all_scrpts.sh ===
#!/bin/bash

# Usage: ./combine_all_scripts.sh [output_file]
output="${1:-all_scripts_combined.sh}"

# Start fresh
echo "#!/bin/bash" > "$output"
echo "# Combined script generated on $(date)" >> "$output"
echo "" >> "$output"

# Loop over all candidate files in the current directory
for file in *; do
  # Skip the output file itself
  [[ "$file" == "$output" ]] && continue

  # Skip non-regular files
  [[ ! -f "$file" ]] && continue

  # Check for .sh extension OR shebang line at top
  if [[ "$file" == *.sh ]] || grep -qE '^#!.*(bash|sh)' "$file"; then
    echo "### === File: $file ===" >> "$output"
    cat "$file" >> "$output"
    echo -e "\n\n" >> "$output"
  fi
done

chmod +x "$output"
echo "✅ Combined scripts saved to: $output"




### === File: countfiles.sh ===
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




### === File: countthes.sh ===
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




### === File: find_sum_files.sh ===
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



### === File: for_loop.sh ===
#!/bin/bash

for i in {a..z};do echo "Letter $i" 

sleep 1

echo $i

done



### === File: function_ex.sh ===
#!/bin/bash

function echome {
echo "I'm in a function"
}


echome
echome



### === File: function_test.sh ===
#!/bin/bash

function add {
  echo $(($1 + $2))
}

function mult {
  echo $(($1 * $2))
}

if [[ "$1" == "add" ]]; then
  add "$2" "$3"
elif [[ "$1" == "mult" ]]; then
  mult "$2" "$3"
else
  echo "Usage: $0 {add|mult} num1 num2"
fi

exit 0




### === File: hello_multi_variable.sh ===
#!/bin/bash

var1="Hello "
var2="World!"

echo "$var1$var2"




### === File: hello.sh ===
#!/bin/bash
echo "Hello World!"




### === File: hello_variable.sh ===
#!/bin/bash


var="Hello World!"

echo $var



### === File: killsleep.sh ===
#!/bin/bash

sleep 30 &
pid=$!

sleep 5

kill $pid







### === File: mean_grades.sh ===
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






### === File: multargs.sh ===
#!/bin/bash

echo $(($1 * $2))

 



### === File: mult.sh ===
#!/bin/bash

var1=5
var2=6

result=$((var1*var2))
echo $result

 



### === File: nested_subshell2.sh ===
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



### === File: nested_subshells.sh ===
#!/bin/bash

echo "Main program!" $BASH_SUBSHELL
(echo "this is a subshell $BASH_SUBSHELL"
(echo "this is another  subshell $BASH_SUBSHELL"
(echo "this is a third subshell $BASH_SUBSHELL" )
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



### === File: read_and_add2.sh ===
#!/bin/bash

read num1 < number1.txt
read num2 < number2.txt

result=$((num1+num2))
echo $result



### === File: read_and_add.sh ===
#!/bin/bash

echo "Please enter first number"
read num1
echo "Please enter second number"
read num2
result=$((num1+num2))
echo "your total number is $result"




### === File: read_name.sh ===
#!/bin/bash
read -p "Enter your name: " name
echo "Hello, $name!"




### === File: return_global.sh ===
#!/bin/bash

function returnglobal {
result=$((1 + 2))

}

function returnsubshell {
result=$((1 + 2))
echo "$result" 
}

retval=$(returnsubshell)
echo $retval


returnglobal

echo $result






### === File: simple_math.sh ===
#!/bin/bash


echo "Enter your math problem: "
read num1 op num2
if [ "$op" = "+" ]; then
    result=$((num1 + num2))
elif [ "$op" = "-" ]; then
    result=$((num1 - num2))
elif [ "$op" = "*" ]; then
    result=$((num1 * num2))
elif [ "$op" = "/" ]; then
    result=$((num1 / num2))
fi

echo "Result is : $result"




### === File: stringcheck.sh ===
#!/bin/bash


var1="Adrian is cool" 
var2="Adrian"
if [[ "$var1" == *"$var2"* ]]; then
    echo "$var2 is a substring of $var1"
fi





### === File: string_stuff.sh ===
#!/bin/bash

var1="gargantuan"


echo $var1
echo ${#var1}

var2=${var1:4:3}


echo $var2
echo ${#var2}

exit 0



### === File: stringtest.sh ===
#!/bin/bash

# Check for exactly 2 arguments
if [[ $# -ne 2 ]]; then
    echo "Must have at least two arguments!"
    exit 1
fi

str1="$1"
str2="$2"

# Check for null (empty) strings
if [[ -z "$str1" ]]; then
    echo "String 1 is null!"
    exit 2
fi

if [[ -z "$str2" ]]; then
    echo "String 2 is null!"
    exit 2
fi

# Compare strings
if [[ "$str1" == "$str2" ]]; then
    echo "Strings are the same"
    exit 0
elif [[ "$str1" < "$str2" ]]; then
    echo "String $str1 comes before $str2"
    exit ${#str1}
else
    echo "String $str2 comes before $str1"
    exit ${#str2}
fi




### === File: sum_unknown_numbers.sh ===
#!/bin/bash

if [[ $# -eq 0 ]]; then
echo "Usage $0 number1 [number2...numberN]"
exit 1

fi

sum=o

for num in "$@"; do

if ! [[ "$num" =~ ^-?[0-9]*\.?[0-9]+$ ]]; then
echo "not a valid number"

continue

fi

sum=$(echo "$sum + $num" | bc)

done

echo "The sum is $sum"



### === File: timesleep.sh ===
#!/bin/bash

var1=$(date +%s)
echo $var1
sleep 10
echo $var2
var2=$(date +%s)
result=$(($var2-$var1))
echo $result

exit 0



