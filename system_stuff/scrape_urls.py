#!/usr/bin/env python3
import sys
import requests

def scrape(url):
    try:
        r = requests.get(url, timeout=10)
        print(f"{url} - {r.status_code}")
    except Exception as e:
        print(f"{url} - ERROR - {e}")

if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Usage: scrape_urls.py https://example.com")
        sys.exit(1)

    scrape(sys.argv[1])

