#!/bin/bash

echo "---- Zip Code ----"
echo "80208" | sed -nE '/^[0-9]{5}$/p'

echo "---- US Phone Number ----"
echo "216-518-1234" | sed -nE '/^[0-9]{3}-[0-9]{3}-[0-9]{4}$/p'

echo "---- Capitalized Name ----"
echo "Nate" | sed -nE '/^[A-Z][a-z]+$/p'

echo "---- IPv4 Address ----"
echo "10.11.12.23" | sed -nE '/^([0-9]{1,3}\.){3}[0-9]{1,3}$/p'

echo "---- Website URL ----"
echo "http://www.yahoo.com" | sed -nE '/^https?:\/\/[a-zA-Z0-9._-]+\.[a-z]{2,6}$/p'

