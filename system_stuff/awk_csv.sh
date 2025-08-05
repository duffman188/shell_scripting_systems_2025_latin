#!/usr/bin/awk -f
# awk csv.sh input.csv

BEGIN {
    FS = ","  # Set field separator to comma
    total_lines = 0
}

{
    print "Line " NR ": " NF " columns"
    total_lines++
}

END {
    print "Total lines: " total_lines
}

