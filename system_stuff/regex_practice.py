import re

# Example regex to match "City, ST 12345"
city_regex = re.compile(r'(\w+), ([A-Z]{2}) (\d{5})')
word_regex = re.compile(r'\b\w+\b') 

# Sample test input
test_strings = [
    "Denver, CO 80202",
    "New York, NY 10001",
    "Not a real address"
]

def main():
    for line in test_strings:
        city_result = city_regex.match(line)
        if city_result:
            print(f"City match: {city_result.groups()}")
        for result in word_regex.findall(line):
            print(f"Found matching '{result}' of type {type(result)} for word regex")

if __name__ == "__main__":
    main()

