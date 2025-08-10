#!/usr/bin/env python3
import re
import sys
from collections import Counter

# Base line parser you started with (ISO date + high-precision time + rest)
match_basic_syslog = re.compile(
    r'^(?P<date>\d{4}-\d{2}-\d{2})\s+'
    r'(?P<ts>\d{2}:\d{2}:\d{2}\.\d+)\s+'
    r'(?P<data>.*)$'
)

# 1) Invalid user: capture username, IP, port
invalid_user_re = re.compile(
    r'Invalid user\s+(?P<user>\S+)\s+from\s+'
    r'(?P<ip>\d{1,3}(?:\.\d{1,3}){3})\s+port\s+(?P<port>\d+)'
)

# 2) Disconnected from: capture user (optional), IP, port
#    Examples:
#      "Disconnected from user alice 203.0.113.5 port 22"
#      "Disconnected from 203.0.113.5 port 22 [preauth]"  (no user)
disconnected_re = re.compile(
    r'Disconnected from(?: user)?\s+(?:(?P<user>\S+)\s+)?'
    r'(?P<ip>\d{1,3}(?:\.\d{1,3}){3})\s+port\s+(?P<port>\d+)'
)

def main():
    if len(sys.argv) <= 1:
        sys.stderr.write("Must provide a file path as argument 1.\n")
        sys.exit(1)

    path = sys.argv[1]
    try:
        fh = open(path, 'r', errors='ignore')
    except OSError as e:
        sys.stderr.write(f"Error opening {path}: {e}\n")
        sys.exit(1)

    invalid_users = []       # list with duplicates to count frequency
    invalid_user_ips = []    # IPs associated with invalid user attempts
    distinct_invalid_users = set()

    auth_users = []          # authenticating/valid users (from Disconnected lines w/ user)
    distinct_auth_users = set()

    with fh:
        for raw in fh:
            line = raw.rstrip('\n')

            # First, parse the base fields (date, timestamp, rest-of-line)
            m = match_basic_syslog.match(line)
            if not m:
                # If the file has lines that don't match the ISO pattern, you can
                # optionally try the classic syslog format here. For now, skip.
                data = line
            else:
                # Uncomment these if you want to echo parsed date/ts:
                # print(f"Line date: {m.group('date')}, ts: {m.group('ts')}")
                data = m.group('data')

            # A) Invalid user lines
            mi = invalid_user_re.search(data)
            if mi:
                user = mi.group('user')
                ip = mi.group('ip')
                # port = mi.group('port')  # captured if you need it later

                invalid_users.append(user)
                invalid_user_ips.append(ip)
                distinct_invalid_users.add(user)
                continue  # don't double-count if it also matches Disconnected

            # B) Disconnected from lines
            md = disconnected_re.search(data)
            if md:
                user = md.group('user')  # may be None
                if user:
                    auth_users.append(user)
                    distinct_auth_users.add(user)

    # Print distinct lists (rubric)
    print("Distinct invalid users:")
    for u in sorted(distinct_invalid_users):
        print(u)

    print("\nDistinct authenticating users (from 'Disconnected from user ...'):")
    for u in sorted(distinct_auth_users):
        print(u)

    # Answers required by rubric
    most_common_invalid_user = (
        Counter(invalid_users).most_common(1)[0] if invalid_users else None
    )
    most_common_invalid_ip = (
        Counter(invalid_user_ips).most_common(1)[0] if invalid_user_ips else None
    )

    print("\n=== Answers ===")
    # These two lines explicitly answer the rubric questions:
    # (1) What was the most common invalid username?
    # (2) What was the most common IP address trying invalid users?
    if most_common_invalid_user:
        print(f"Most common invalid username: {most_common_invalid_user[0]} "
              f"(count={most_common_invalid_user[1]})")
    else:
        print("Most common invalid username: N/A")

    if most_common_invalid_ip:
        print(f"Most common IP trying invalid users: {most_common_invalid_ip[0]} "
              f"(count={most_common_invalid_ip[1]})")
    else:
        print("Most common IP trying invalid users: N/A")

if __name__ == "__main__":
    main()

