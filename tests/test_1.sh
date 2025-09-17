#!/bin/bash

echo "Setup..."

sudo systemctl start mysql
sudo mysql -h 127.0.0.1 --user=root --password=root < ./tests/db_schema.sql
sudo mysql -h 127.0.0.1 --user=root --password=root tp < ./tests/db_data.sql

echo "End setup..."

echo "Testing..."

sudo mysql -h 127.0.0.1 --user=root --password=root --table tp < ./tests/1.sql 2> /dev/null > out.txt

result="out.txt"
expected="expected_1.txt"

if diff "$result" "$expected" &> /dev/null; then
    exit 0
else
    exit 1
fi