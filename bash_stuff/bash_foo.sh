#!/bin/bash
grep mouse < alice.txt | grep -vi dormouse | cut -d ' ' -f 3 | tail -n 20 | head -n 5 | tr a-f A-F > bash_fu.txt
