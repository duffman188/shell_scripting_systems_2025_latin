#!/bin/bash

# Usage: ./awk\ csv.sh input.csv

awk -F',' '
{
    print "Line " NR ": " NF " columns"
    total_lines = NR
}
END {
    print "Total lines: " total_lines
}' "$1"

