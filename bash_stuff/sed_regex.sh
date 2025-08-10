#!/bin/bash                                                                             │
                                                                                        │
# Sample log lines (or you could read from a file)                                      │
logs=(                                                                                  │
  "2023-07-08 22:04:39.986781188 Invalid user priv_user from 94.127.215.194 port 20904" │
  "2023-07-08 22:04:47.178106823 Invalid user postgres_user from 94.127.215.194 port 209│
05"                                                                                     │
  "2023-07-12 22:39:51.465609217 Invalid user gns3 from 161.35.117.44 port 59580"       │
)                                                                                       │
                                                                                        │
# Loop through and apply sed                                                            │
for line in "${logs[@]}"; do                                                            │
  echo "$line" | sed -nE 's/.*Invalid user ([^ ]+) from ([0-9.]+) port ([0-9]+)/Username│
: \1, IP: \2, Port: \3/p'                                                               │
done                                                      
