#!/usr/bin/env python3
import re

# Test data (fixed the accidental line wrap in 999-4653)
test_strings = [
    "Denver, CO 80208",
    "George C. Wallace",
    "800-555-2424",
    "999-4653",
]

# 1) City, State ZIP  (your version was fine; keeping it)
city_regex = re.compile(r'^[A-Za-z .-]+,\s?[A-Z]{2}\s\d{5}$')

# 2) Full name (First [optional middle initials with periods] Last)
#    Examples: "Ada Lovelace", "George C. Wallace", "Jean-Luc J. Picard"
name_regex = re.compile(r'^[A-Z][a-zA-Z-]+(?:\s+[A-Z]\.)*\s+[A-Z][a-zA-Z-]+$')

# 3) Phone numbers
#    Match 10-digit with dashes (###-###-####) OR 7-digit local (###-####)
phone_regex = re.compile(r'^(?:[2-9]\d{2}-\d{3}-\d{4}|\d{3}-\d{4})$')

def main():
    print("== City/State Matches ==")
    for line in test_strings:
        if city_regex.match(line):
            print(line)

    print("\n== Full Name Matches ==")
    for line in test_strings:
        if name_regex.match(line):
            print(line)

    print("\n== Phone Number Matches ==")
    for line in test_strings:
        if phone_regex.match(line):
            print(line)

if __name__ == "__main__":
    main()

