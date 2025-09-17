#!/bin/bash

echo "Testing..."

sudo mysql -h 127.0.0.1 --user=root --password=root --table tp < 5.sql 2> /dev/null > out.txt

result="out.txt"
expected="expected_5.txt"

if diff "$result" "$expected" &> /dev/null; then
    exit 0
else
    exit 1
fi