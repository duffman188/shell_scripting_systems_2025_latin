import re
import sys
from collections import Counter

# Match full syslog line
match_basic_syslog = re.compile(r'^(?P<date>\d{4}-\d{2}-\d{2}) (?P<ts>\d{2}:\d{2}:\d{2}\.\d{9}) (?P<data>.*)$')

# Match invalid user line
invalid_user_re = re.compile(r'Invalid user (\S+) from ([\d.]+) port (\d+)')

# Match disconnected user line
disconnected_user_re = re.compile(r'Disconnected from (\S+) port (\d+)')

# Lists for tracking
invalid_usernames = []
invalid_user_ips = []
disconnected_ips = []

def main():
    with open(sys.argv[1], 'r') as logfile:
        for line in logfile:
            curr_match = match_basic_syslog.match(line)
            if curr_match:
                data = curr_match.groupdict()['data']

                # Check for invalid user
                iu_match = invalid_user_re.search(data)
                if iu_match:
                    username, ip, port = iu_match.groups()
                    invalid_usernames.append(username)
                    invalid_user_ips.append(ip)
                    print(f"[INVALID] User: {username}, IP: {ip}, Port: {port}")

                # Check for disconnected user
                dis_match = disconnected_user_re.search(data)
                if dis_match:
                    ip, port = dis_match.groups()
                    disconnected_ips.append(ip)
                    print(f"[DISCONNECTED] IP: {ip}, Port: {port}")

    print("\n--- Summary ---")

    # Distinct invalid usernames
    distinct_invalid_users = set(invalid_usernames)
    print(f"Distinct invalid usernames: {distinct_invalid_users}")

    # Distinct IPs attempting invalid logins
    distinct_invalid_ips = set(invalid_user_ips)
    print(f"Distinct IPs with invalid login attempts: {distinct_invalid_ips}")

    # Most common invalid username
    if invalid_usernames:
        most_common_user = Counter(invalid_usernames).most_common(1)[0]
        print(f"Most common invalid username: {most_common_user[0]} ({most_common_user[1]} times)")  # required answer
    else:
        print("No invalid usernames found.")

    # Most common invalid IP
    if invalid_user_ips:
        most_common_ip = Counter(invalid_user_ips).most_common(1)[0]
        print(f"Most common IP attempting invalid logins: {most_common_ip[0]} ({most_common_ip[1]} times)")  # required answer
    else:
        print("No invalid login IPs found.")

if __name__ == "__main__":
    if len(sys.argv) > 1:
        main()
    else:
        sys.stderr.write("Must provide a file path as argument 1.\n")

